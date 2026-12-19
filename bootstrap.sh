#!/usr/bin/env bash
# bootstrap.sh — sets up a freshly installed Linux machine.
#
# Steps:
#   1. Install the minimal packages (git, gh, SSH client).
#   2. Generate an SSH key for this machine and register it on GitHub.
#   3. Clone the dotfiles (bare repo) and check them out.
#   4. Run ~/.config/bootstrap/post-clone.sh if it exists (it ships with the dotfiles).
#
# Supported distros: Debian/Ubuntu (apt), Fedora (dnf), Arch (pacman) and derivatives.
#
# Usage:
#   DOTFILES_REPO=git@github.com:YOUR_USERNAME/dotfiles.git bash bootstrap.sh
#
# This file is public: it must not contain anything sensitive.
set -euo pipefail

DOTFILES_REPO="${DOTFILES_REPO:-git@github.com:YOUR_USERNAME/dotfiles.git}"
DOTFILES_DIR="$HOME/.dotfiles"
POST_CLONE="$HOME/.config/bootstrap/post-clone.sh"
KEY="$HOME/.ssh/id_ed25519"

SUDO=""
PM=""

log()  { printf '\n==> %s\n' "$*"; }
warn() { printf 'WARNING: %s\n' "$*" >&2; }
die()  { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

check_config() {
  if [[ "$DOTFILES_REPO" == *YOUR_USERNAME* ]]; then
    die "Set DOTFILES_REPO to the SSH URL of your dotfiles, e.g.: DOTFILES_REPO=git@github.com:your-username/dotfiles.git bash bootstrap.sh"
  fi
}

detect_system() {
  [[ -r /etc/os-release ]] || die "Cannot find /etc/os-release."
  # shellcheck disable=SC1091
  . /etc/os-release
  local ids=" ${ID:-} ${ID_LIKE:-} "
  case "$ids" in
    *" arch "*)                PM=pacman ;;
    *" fedora "*)              PM=dnf ;;
    *" debian "*|*" ubuntu "*) PM=apt ;;
    *) die "Unsupported distro (${PRETTY_NAME:-unknown}). Add its package manager to install_packages()." ;;
  esac
  if [[ $EUID -ne 0 ]]; then
    command -v sudo >/dev/null || die "sudo is required (or run as root)."
    SUDO="sudo"
  fi
  log "System: ${PRETTY_NAME:-unknown} (package manager: $PM)"
}

install_packages() {
  log "Step 1/4: installing base packages"
  case "$PM" in
    apt)
      $SUDO apt-get update
      $SUDO apt-get install -y git openssh-client
      $SUDO apt-get install -y gh \
        || warn "Could not install gh from this release's repos; the key will have to be registered by hand."
      ;;
    dnf)
      $SUDO dnf install -y git gh openssh-clients
      ;;
    pacman)
      # If this fails with 404 errors, upgrade the system first: sudo pacman -Syu
      $SUDO pacman -S --needed --noconfirm git github-cli openssh
      ;;
  esac
}

setup_ssh_key() {
  log "Step 2/4: SSH key for this machine"
  local title user
  title="$(uname -n)-$(date +%F)"
  user="$(id -un)"

  mkdir -p "$HOME/.ssh"
  chmod 700 "$HOME/.ssh"

  if [[ -e "$KEY" ]]; then
    echo "$KEY already exists; not generating another one."
  else
    # ssh-keygen will ask for a passphrase: use one.
    ssh-keygen -t ed25519 -a 100 -f "$KEY" -C "$user@$title"
  fi

  if command -v gh >/dev/null; then
    if ! gh auth status -h github.com >/dev/null 2>&1; then
      # Browser/device-code login with permission to manage keys.
      # On WSL, if the browser does not open, open the URL that gh prints yourself.
      gh auth login -h github.com -p ssh -s admin:public_key -w --skip-ssh-key
    fi
    gh ssh-key add "$KEY.pub" --title "$title" \
      || warn "Could not register the key with gh (was it already registered?)."
  else
    echo
    echo "Add this public key at https://github.com/settings/ssh/new :"
    echo
    cat "$KEY.pub"
    echo
    read -r -p "Press Enter once you have added it... " _
  fi

  echo
  echo "Testing the connection to GitHub. If ssh asks about the github.com fingerprint,"
  echo "compare it with the one GitHub publishes in its documentation (\"GitHub's SSH key fingerprints\")."
  local out
  out="$(ssh -T git@github.com 2>&1 || true)"
  echo "$out"
  grep -q "successfully authenticated" <<<"$out" \
    || die "GitHub did not authenticate the key. Check that it is registered at https://github.com/settings/keys"
}

clone_dotfiles() {
  log "Step 3/4: dotfiles"
  if [[ -d "$DOTFILES_DIR" ]]; then
    warn "$DOTFILES_DIR already exists; skipping the clone."
    return 0
  fi

  git clone --bare "$DOTFILES_REPO" "$DOTFILES_DIR"
  local dot=(git --git-dir="$DOTFILES_DIR" --work-tree="$HOME")

  # Move aside any existing files that the checkout would overwrite.
  local backup f moved=0
  backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
  while IFS= read -r -d '' f; do
    if [[ -e "$HOME/$f" || -L "$HOME/$f" ]]; then
      mkdir -p "$backup/$(dirname "$f")"
      mv "$HOME/$f" "$backup/$f"
      moved=1
    fi
  done < <(git --git-dir="$DOTFILES_DIR" ls-tree -r -z --name-only HEAD)
  if [[ $moved -eq 1 ]]; then
    echo "Existing files moved to $backup"
  fi

  "${dot[@]}" checkout
  "${dot[@]}" config --local status.showUntrackedFiles no
}

run_post_clone() {
  log "Step 4/4: post-clone configuration"
  if [[ -f "$POST_CLONE" ]]; then
    bash "$POST_CLONE"
  else
    warn "$POST_CLONE does not exist; nothing more to run."
  fi
}

main() {
  check_config
  detect_system
  install_packages
  setup_ssh_key
  clone_dotfiles
  run_post_clone
  log "Bootstrap finished. Open a new shell session so the dotfiles take effect."
}

# The call to main goes last: if the download is cut short, nothing runs half-way.
main "$@"
