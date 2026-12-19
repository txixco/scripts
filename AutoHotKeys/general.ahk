; ***************************
; * Common Global Variables *
; ***************************

;Menu TRAY, Icon, %ForcePharmaDir%\ForcePharma.exe
SetTitleMatchMode 2

filas := 2

VPNStarted := true
LINKS_PATH := "C:\users\ruedacfr\Links"
A_LocalAppData := EnvGet("LOCALAPPDATA")

; *************
; * Functions *
; *************

#include functions.ahk

; **************
; * Hotstrings *
; **************

:*:@proton::frueda@protonmail.com
:*:@tuta::frueda@tuta.com
:*:@outlook::txixco@outlook.com
:*:@txixco::txixco@gmail.com
:*:@frueda::fruedadev@gmail.com

:*:@kindle::txixco_kindle@kindle.com

:*:@madrid::ruedacfr@madrid.es

:*r:#intcel::+34621088186
:*:#cel::621088186
:*:#empl::242505

:*:#exp::Le envío correo de acceso al expediente.
:*:#dupl::Le envío correo de duplicidad.
:*:#cita::Le envío correo de cita.
:*:#estatus::Le envío correo de estatus.
:*:#noem::No da ningún medio de contacto para responder.

:*:#ln::{
    Send "/time"
    Sleep 500
    Send "{Enter}"

    SendText " #sgepyc"
    Sleep 500
    Send "{Enter}"

    SendText "#incidencia"
    Sleep 500
    Send "{Enter}"
}

:*:#ahora::{
    SendInput FormatTime(A_Now, "dd/MM/yyyy HH:mm:ss")
}

:*:#hoy::{
    SendInput FormatTime(A_Now, "dd/MM/yyyy")
}

:*:#semana::{
    SendInput FormatTime(A_Now, "YWeek")
}

:*:#tmtd::Changed the status to 'Automated'
:*:#nvld::Changed the status to 'Invalid'
:*:#dplct::Changed the status to 'Duplicate'
:*r:#jcomment::JIRA ID #AQA-

::fjr::Francisco J. Rueda
:*:yw::you're welcome
:*:np::no problem

:*:mdfdb:: {
    Comment := "Modified by " . GetComment()
    SendInput %Comment%
    Return
}

:*:crtdb:: {
    Comment := "Created by " . GetComment()
    SendInput %Comment%
    Return
}

:*:rucf::RUCF731010579
:*:curp::RUCF731010HNEDLR09

::mgus:: {
    SendInput "+{Tab} ^+{Right}"
    bak := A_Clipboard
    SendInput "^{Insert}"
    ClipWait
    SendInput "{Tab 4}Ok, muchas gracias A_Clipboard.{Enter 2}Un saludo.{Enter}"
    Sleep 1000
    A_Clipboard := %bak%
    return
}

::gus::Gracias por adelantado y un saludo.
::sld::Un saludo.

::tbr::Thanks and best regards.
::tia::Thanks in advance and best regards.

; Emojis
:*:#besos::`:kissing_heart`:`:kissing_heart`:`:kissing_heart`:
;:*::)::🙂
;:*:|)::😊
;:*:;)::😉
;:*:B)::😎
;:*:;P::😜
;:*::P::😛
;:*::D::😄
;:*:|D::😁
;:*:XD::😂
;:*::B::🤭
;:*:O:)::😇
;:*::(::😟
;:*:K(::😔
;:*::,(::😢

; *********************
; * Hotkeys - Letters *
; *********************

$Space:: Send(GetKeyState("ScrollLock","T") = "D" ? "_" : "{Space}")

#A::OpenBrowser("https://alexa.amazon.com.mx", "Amazon Alexa", 60)
#B::OpenBrowser("https://www.bible.com/", "Biblia")
#^B::OpenBrowser("https://my.bible.com/es-ES/users/txixco/reading-plans/64-reading-gods-story/subscription/597501492", "Mozilla Firefox")
#!B:: {
    Months := ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]
    Day := FormatTime(A_Now, "d")
    Month := FormatTime(A_Now, "M")
    URL := "http://www.spurgeon.com.mx/chequera/" Day Months[Month] ".html"
    OpenBrowser(URL, "Meditaciones Diarias")

    return
}

#C:: {
    Comment := GetComment()
    Send Comment "{Escape}"
    return
}

#^C::counter := 1
#!C:: {
    Send [%counter%]
    counter++
    return
}

#+C:: {
    CalGui := Gui("-Caption +ToolWindow")
    Cal := CalGui.Add("MonthCal")

    CalGui.OnEvent("Escape", CalGui_Escape)
    CalGui_Escape(thisGui) {
        thisGui.Destroy()
    }

    CalGui.Show()
    CalGui.GetPos( , , &CalW, &CalH)
    WinGetPos(, , , &TrayH, "ahk_class Shell_TrayWnd")

    x := A_ScreenWidth - CalW
    y := A_ScreenHeight - CalH - TrayH
    CalGui.Show("x" x " y" y " w" CalW " h" CalH)
}

#+D:: {
    obj := ShowHotkeys("dictionaries")

    url := obj.URL
    title := obj.Title

    if (url != "")
        OpenBrowser(url, title, "70")

    return
}

#E::Run "C:\Programs\Misc\Explorer++.exe"
#+E::Run A_Programs "\Double Commander"
#F::Run "C:\Program Files (x86)\FileSeek\FileSeek.exe"
#+F::OpenBrowser("http://feedly.com/", "All")
#H::Run "C:\Datos\Documents\Laboral\horas-2026.ods"
#I::Send "2528116{Tab}Sg286T32"
#+M:: {
    Run LINKS_PATH "\Microsoft Teams.lnk"
    title := "Microsoft Teams"
    CenterWindow(title, , 60)

    return
}

#N::Run LINKS_PATH "\Utils\Neovim"
#+N::Run A_Programs "\Joplin.lnk"
#^N:: {
    Run LINKS_PATH "\Utils\Neovim" "%A_LocalAppData%\nvim\init.vim"
    return
}

#O:: Run A_LocalAppData "\Vivaldi\Application\vivaldi.exe --new-window https://configure.zsa.io/ergodox-ez/layouts/P5DJE/latest"
#T:: {
    Run LINKS_PATH "\Utils\Debian.lnk"
    CenterWindow("Debian", , 50, 0.70)
    Return
}

#!T::Run "powershell.exe"

; Change selected text case - To lower
#^T:: {
    bak := A_Clipboard	; So it can be restored
    Send "^{Insert}"
    ClipWait
    A_Clipboard := StrLower(A_Clipboard)
    Send A_Clipboard
    A_Clipboard := %bak%

    return
}

; Change selected text case - To upper
#^+T:: {
    bak := A_Clipboard	; So it can be restored
    Send "^{Insert}"
    ClipWait
    A_Clipboard := StrUpper(A_Clipboard)
    Send A_Clipboard
    A_Clipboard := %bak%

    return
}

; Change selected text case - To title
#^!T:: {
    bak := A_Clipboard	; So it can be restored
    Send "^{Insert}"
    ClipWait
    A_Clipboard := StrLower(A_Clipboard)
    Send "+{Insert}"
    A_Clipboard := %bak%

    return
}

#^W::CenterWindow("", , 40)
#!W::CenterWindow("", , 60)
#^!W::CenterWindow("", , 60, 10)

; Open Outlook
#Z::Run "outlook.exe"

; *************************
; * Hotkeys - Non-Letters *
; *************************

; Send more than one zeros
^0:: Send 00
!0:: Send 000

; Unicode characters
;<^>!4:: Send €
<^>!`:: Send "º"
<^>!+`:: Send "ª"
<^>!.:: Send "…"

; Show selection length
#F2::
	{
        bak := A_Clipboard	; So it can be restored
        Send "^{Insert}"
        ClipWait
        MsgBox "Longitud: " . StrLen(A_Clipboard)
        Send "+{Insert}"
        A_Clipboard := %bak%
        return
    }

; Titulize a string
#!F2::
    {
        bak := A_Clipboard	; So it can be restored
        Send "^{Insert}"
        ClipWait
        A_Clipboard := RegExReplace(A_Clipboard, " (.)?", "$U1")
        A_Clipboard := RegExReplace(A_Clipboard, "([-_]+)(.)?", "$1$U2")
        Send "+{Insert}"
        A_Clipboard := %bak%
        return
    }

; Decamel-case a string
#^F2::
    {
        string := RegExReplace(A_Clipboard, "([A-Z][a-z0-9]*)", " $1")
        string := RegExReplace(string, "(^[a-z])", "$U1")
        Send %string%
        return
    }

; Constantize a string
#+F2::
    {
        string := RegExReplace(A_Clipboard, "([A-Z][a-z0-9]*)", "_$U1")
        string := RegExReplace(string, "(^[a-z])", "$U1")
        Send %string%
        return
    }

; Actions for this script
#F4::Run LINKS_PATH "\Utils\Neovim.lnk " A_ScriptFullPath
#F5::Reload
#F6::Suspend

; WordReference Engish-Spanish
#F8::
	{
        bak := A_Clipboard	; So it can be restored
        Send "^{Insert}"
        ClipWait
        A_Clipboard := StrLower(A_Clipboard)
        Run "http://www.wordreference.com/es/translation.asp?tranword=" A_Clipboard
        A_Clipboard := %bak%
        return
    }

; WordReference Spanish-Engish
#+F8::
	{
        bak := A_Clipboard	; So it can be restored
        Send "^{Insert}"
        ClipWait
        A_Clipboard := StrLower(A_Clipboard)
        Run "http://www.wordreference.com/es/en/translation.asp?spen=" A_Clipboard
        A_Clipboard := %bak%
        return
    }

; Temporal HotKeys

tabs := 0
#F9::SendInput "{Tab " tabs "}"
#!F9::tabs := InputBox("Number of repetitions?", "Set variables", , tabs)
#+F9:: {
    bak := A_Clipboard	; So it can be restored
    Send "^{Insert}"
    ClipWait
    A_Clipboard := RegExReplace(A_Clipboard, "_", "")
    Send "+{Insert}"
    A_Clipboard := bak

    return
}

#^F9:: {
    string := InputBox("String to write?", "Set variables", , %string%)
    Sleep 500
    Send string

    return
}

!F9::WinMinimize "A"
!F10:: {
   MX := WinGetMinMax("A")
   if MX
      WinRestore "A"
   else
      WinMaximize "A"

   return
}

!+F10:: {
   WinRestore "A"
   WinMove "A", ,317, 11, 800, 850

   return
}

; Append selected text to the clipboard, separated by ', '
!Insert::
	{
        bak := A_Clipboard
        Send "^{Insert}"
        ClipWait
        A_Clipboard := %bak%, A_Clipboard
    ;	Sort clipboard, N D,
        return
    }

; Paste in Irfanview the image in the clipboard
#Insert::Run '"%A_ProgramFiles%\IrfanView\i_view64.exe" /clippaste'

; *********************
; * Hotkeys - Unicode *
; *********************

<^>!<::Send "{U+00AB}"
<^>!>::Send "{U+00BB}"

; *******************
; * Multimedia Real *
; *******************

^Media_Play_Pause:: Run "%A_AppData%\Spotify\Spotify.exe"

+Media_Play_Pause:: {
    obj := ShowHotkeys("spotify")
    name := obj.Name
    if (name == "")
        return

    file := Format("{}\Spotify\{}.url", LINKS_PATH, name)

    Run %file%

    return
}

Browser_Home:: Run A_LocalAppData "\..\Local\Vivaldi\Application\vivaldi.exe"
!Browser_Home:: Run "C:\Program Files\Mozilla Firefox\firefox.exe"
^Browser_Home:: Run "C:\Program Files\Mozilla Firefox\firefox.exe" A_Clipboard
+Browser_Home:: {
    obj := ShowHotkeys("browsers")
    Run obj.program

    return
}

; *******************
; * Window movement *
; *******************
#+Left::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinX -= 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#+Right::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinX += 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#+Up::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinY -= 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#+Down::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinY += 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#!Left::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinX += 5
        WinW -= 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#!Right::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinX -= 5
        WinW += 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#!Up::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinY += 5
        WinH -= 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

#!Down::
	{
        WinGetPos(&WinX, &WinY, &WinW, &WinH, "A")
        WinY -= 5
        WinH += 10
        MoveWindow(WinX, WinY, WinW, WinH)

        return
    }

MoveWindow(WinX, WinY, WinW, WinH) {
    WinMove("A", , WinX, WinY, WinW, WinH)
    return
}

; *****************
; * Other scripts *
; *****************

;#include programacion.ahk
;#include VirtuaWin.ahk
;#include sql.ahk

#include audio.ahk
