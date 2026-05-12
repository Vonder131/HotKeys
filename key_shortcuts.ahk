; Alt + T: Windows Terminal (WSL Index 3)
!t::
{
    if WinExist("ahk_exe WindowsTerminal.exe")
        WinActivate
    else
        Run 'wt.exe'
}

; Alt + C for Chrome
!c::
{
    if WinExist("ahk_exe chrome.exe")
        WinActivate
    else
        Run "chrome.exe"
}

; Alt + E for File Explorer
!e::
{
    if WinExist("ahk_class CabinetWClass")
        WinActivate
    else
        Run "explorer.exe"
}

; Alt + V for VS Code
!v::
{
    if WinExist("ahk_exe Code.exe")
        WinActivate
    else
        Run "code" ; Usually in PATH, if not use full path to Code.exe
}


; Alt + N: Notepad++
!n::
{
    if WinExist("ahk_exe notepad++.exe")
        WinActivate
    else
        ; If this doesn't open, you may need the full path like:
        ; Run "C:\Program Files\Notepad++\notepad++.exe"
        Run "notepad++.exe"
}

; Alt + M for Teams (M for Microsoft Teams)
!m::
{
    if WinExist("ahk_exe ms-teams.exe")
        WinActivate
    else
        Run "ms-teams.exe"
}

; Alt + Enter to toggle Maximize/Restore
!Enter::
{
    activeWin := WinExist("A") ; Get the active window
    if !activeWin
        return

    ; Check the state of the window
    ;  1 = Maximized
    ;  0 = Neither (Restored/Normal)
    ; -1 = Minimized
    windowState := WinGetMinMax(activeWin)

    if (windowState = 1)
    {
        WinRestore(activeWin)
    }
    else
    {
        WinMaximize(activeWin)
    }
}