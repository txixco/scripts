#Include <Jxon>

GetComment() {
    type := InputBox("Escribe el tipo de correo", "Tipo de correo")
    if (type.Result = "Cancel")
        return ""

    return "Le envío correo de " type.Value "."
}

Explorer(file) {
	Run explorer.exe %file%
		return
}

GetChar() {
    ih := InputHook("L1")
    ih.Start()
    ih.Wait()

    return ih.Input()
}

ShowHotkeys(Program) {
    Program := StrUpper(Program)  ; Convierte a mayúsculas
    file := A_ScriptDir "\HTK\" Program ".htk"

    if !FileExist(file) {
        MsgBox "No se encontró el archivo: " file
        return
    }

    MyText := FileRead(file)
	json := Jxon_Load(MyText)
	count := json.Count()
    hotkeys := FileRead(file)

    gui := Gui()
    gui.Opt("+Caption +AlwaysOnTop +Disabled -SysMenu +Owner")
    gui.BackColor := "AAAAAA"
    gui.Opt("+LastFound")
    WinSetTransparent(220)

	for key, value in json {
		name := value.Name
        gui.Add("Text", key "`t" name)
    }

    gui.Show()

    key := GetChar()

    gui.Destroy()

    return json[key]
}

CenterWindow(WinTitle := "", Width := -1, WidthPercent := 50, Proportion := -1, ShiftPercent := 0) {
    if (WinTitle = "")
        WinTitle := WinGetTitle("A")

    if (Width = -1)
        Width := A_ScreenWidth * WidthPercent / 100

    if (Proportion = -1)
        Height := A_ScreenHeight * 0.80
    else
        Height := Width * Proportion

    Shift := A_ScreenWidth * ShiftPercent / 100
    X := (A_ScreenWidth / 2) - (Width / 2) - Shift
    Y := (A_ScreenHeight / 2) - (Height / 2)

    MyWinWait(WinTitle, "", 10)

    WinRestore(WinTitle)
    WinMove(X, Y, Width, Height, WinTitle)
}

OpenBrowser(URL, WinTitle, WidthPercent:=50, Alternative:=False) {
    if (Alternative) {
        Run '"C:\Program Files\qutebrowser\qutebrowser.exe" --target window ' URL
    } else {
        Run '"C:\Users\fjruedac\AppData\Local\Vivaldi\Application\vivaldi.exe" /new-window ' URL
        ;Run "C:\Program Files\Mozilla Firefox\firefox.exe" -new-window %URL%
    }

    CenterWindow(WinTitle, , WidthPercent)
}

OpenMultiBrowser(WinTitle, WidthPercent:=50, URLs*) {
    for index, url in URLs {
    	if (index = 1) {
    	    OpenBrowser(URL, WinTitle, WidthPercent)
    	} else {
    	    Run '"C:\Program Files\Mozilla Firefox\firefox.exe" -new-tab ' URL
    	    ;Run "C:\Program Files\qutebrowser\qutebrowser.exe" --target tab-bg-silent %url%
    	}
    }
}

MyWinWait(WinTitle, WinText, Time) {
    try {
        WinWait(WinTitle, WinText, Time)
    } catch {
        String := "Timeout opening the window with "
		if (WinTitle != "") {
			String .= "title " WinTitle
            if (WinText != "")
                String .= " and "
    	}

	    if (WinText != "")
		    String .= "text " . WinText

	    MsgBox String '.'
	    Exit
    }
}

WaitUserInput(WinTitle, WinText, Time)
{
	MyWinWait(WinTitle, WinText, Time)
		WinWaitClose
}


