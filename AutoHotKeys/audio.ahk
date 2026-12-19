Persistent()			; This keeps the script running permanently.
#SingleInstance		; Only allows one instance of the script to run.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Win+Play to change Audio Playback Device
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#Media_Play_Pause:: {
    device += 1
    device:=Mod(device, 3)

    Switch device {
        Case 0:
        Run '"C:\Programs\NirCmd\nircmdc" setdefaultsounddevice "Speakers"', , "Hide"
        soundToggleBox("Speakers")
        return
        Case 1:
        Run '"C:\Programs\NirCmd\nircmdc" setdefaultsounddevice "Headphones"', , "Hide"
        soundToggleBox("Headphones")
        return
        Case 2:
        Run '"C:\Programs\NirCmd\nircmdc" setdefaultsounddevice "HDMI"', , "Hide"
        soundToggleBox("HDMI")
        return
    }
}

; Display sound toggle GUI
soundToggleBox(Device) {
	if (WinExist "soundToggleWin")
        SoundGui.Destroy()
	
    SoundGui := Gui("+ToolWindow -Caption +0x400000 +alwaysontop", "soundToggleWin")
    SoundGui.Add("Text", "x35 y8", "Default sound: " Device)

	screenx := SysGet(0)
	screeny := SysGet(1)
	xpos := screenx - 275
	ypos := screeny - 100

    SoundGui.Show("NoActivate x%xpos% y%ypos% h30 w200")
	
	SetTimer soundToggleClose(SoundGui), 2000
}

soundToggleClose(SGui) {
    SetTimer soundToggleClose, "off"
    SGui.Destroy()
}
