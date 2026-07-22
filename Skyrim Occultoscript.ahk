;\\\\\\\\\\\\\\\Skyrim Occultoscript///////////////v2


#Requires AutoHotkey v2.0
SendMode "Input"
A_MaxHotkeysPerInterval := 150

;change this to False if you dont want sound when alt tabing/returning to the game

enablesound := True

;optional jingle at startup remove /* and */ if you want it

/*
SoundBeep 300, 100
Sleep 100
SoundBeep 350, 100
Sleep 150
SoundBeep 400, 120
Sleep 120
SoundBeep 450, 120
Sleep 150
SoundBeep 500, 100
Sleep 120
SoundBeep 550, 150
Sleep 150
SoundBeep 600, 150
Sleep 120
SoundBeep 650, 200
Sleep 150
SoundBeep 600, 100
Sleep 120
SoundBeep 550, 100
Sleep 150
SoundBeep 500, 250
*/

; ---------- list of timers ----------
; timers are listed here to know what is repeatedlly called in the script
goto endoftimerlist

;timer for the "is skyrim focused logic" and changing the ON/OFF state of keybinds acordinglly
IsskyrimActiveTimer:
SetTimer(IsskyrimActive, 250)
goto IsskyrimActive

;timer to check if skyrim is opened, and then opening the according poppUp if not
IsSkyrimOpenedTimer:
SetTimer(IssKyrimOpened, 2000)
goto IsSkyrimOpened

endoftimerlist:

; --------- define the keys alteration and fonction to turn it on or OFF ---------
; ( list of keys name here : https://www.autohotkey.com/docs/v2/KeyList.htm )
; If you want to change the keys and what they emulate, the first key is the key you will press
; the second key in each line is the one the pc will think you press
; ( blind means pressing shift or ctrl for exemple will still trigger the key swap and also trigger the combo key (ex you want to run and go forward))
; Up and down is pretty self explanatory, its the state of the key you want it to be when you press or release
; you can add as much as you want and delete the actual ones obviouslly, DONT FORGET that the keys also need to be in the two fonctions that folows, just put on in the first one and Off in the second one like thoses ones right now

; structure of a key: 
; Hotkey("*YOURKEYNAME", (*) => Send("{Blind}{THEKEYNAMETOEMULATE down}"), "OFF")
; Hotkey("*YOURKEYNAME Up", (*) => Send("{Blind}{THEKEYNAMETOEMULATE Up}"), "OFF")


; This part Predefine remap hotkeys in OFF state
global keysareenabled := false

Hotkey("*Numpad1", (*) => Send("{Blind}{e down}"), "OFF")
Hotkey("*Numpad1 Up", (*) => Send("{Blind}{e Up}"), "OFF")
Hotkey("*Numpad2", (*) => Send("{Blind}{f down}"), "OFF")
Hotkey("*Numpad2 Up", (*) => Send("{Blind}{f Up}"), "OFF")
Hotkey("*Numpad3", (*) => Send("{Blind}{r down}"), "OFF")
Hotkey("*Numpad3 Up", (*) => Send("{Blind}{r Up}"), "OFF")
Hotkey("*Numpad4", (*) => Send("{Blind}{a down}"), "OFF")
Hotkey("*Numpad4 Up", (*) => Send("{Blind}{a Up}"), "OFF")
Hotkey("*Numpad5", (*) => Send("{Blind}{w down}"), "OFF")
Hotkey("*Numpad5 Up", (*) => Send("{Blind}{w Up}"), "OFF")
Hotkey("*Numpad6", (*) => Send("{Blind}{x down}"), "OFF")
Hotkey("*Numpad6 Up", (*) => Send("{Blind}{x Up}"), "OFF")
Hotkey("*Numpad8", (*) => Send("{Blind}{c down}"), "OFF")
Hotkey("*Numpad8 Up", (*) => Send("{Blind}{c Up}"), "OFF")
Hotkey("*Up", (*) => Send("{Blind}{z down}"), "OFF")
Hotkey("*Up Up", (*) => Send("{Blind}{z up}"), "OFF")
Hotkey("*Down", (*) => Send("{Blind}{s down}"), "OFF")
Hotkey("*Down Up", (*) => Send("{Blind}{s up}"), "OFF")
Hotkey("*Left", (*) => Send("{Blind}{q down}"), "OFF")
Hotkey("*Left Up", (*) => Send("{Blind}{q up}"), "OFF")
Hotkey("*Right", (*) => Send("{Blind}{d down}"), "OFF")
Hotkey("*Right Up", (*) => Send("{Blind}{d up}"), "OFF")

; fonction to remap hotkeys On
EnableSkyrimHotkeys() 
{
    global keysareenabled := true
    Hotkey("*Numpad1", (*) => Send("{Blind}{e down}"), "On")
    Hotkey("*Numpad1 Up", (*) => Send("{Blind}{e Up}"), "On")
    Hotkey("*Numpad2", (*) => Send("{Blind}{f down}"), "On")
    Hotkey("*Numpad2 Up", (*) => Send("{Blind}{f Up}"), "On")
    Hotkey("*Numpad3", (*) => Send("{Blind}{r down}"), "On")
    Hotkey("*Numpad3 Up", (*) => Send("{Blind}{r Up}"), "On")
    Hotkey("*Numpad4", (*) => Send("{Blind}{a down}"), "On")
    Hotkey("*Numpad4 Up", (*) => Send("{Blind}{a Up}"), "On")
    Hotkey("*Numpad5", (*) => Send("{Blind}{w down}"), "On")
    Hotkey("*Numpad5 Up", (*) => Send("{Blind}{w Up}"), "On")
    Hotkey("*Numpad6", (*) => Send("{Blind}{x down}"), "On")
    Hotkey("*Numpad6 Up", (*) => Send("{Blind}{x Up}"), "On")
    Hotkey("*Numpad8", (*) => Send("{Blind}{c down}"), "On")
    Hotkey("*Numpad8 Up", (*) => Send("{Blind}{c Up}"), "On")
    Hotkey("*Up", (*) => Send("{Blind}{z down}"), "On")
    Hotkey("*Up Up", (*) => Send("{Blind}{z Up}"), "On")
    Hotkey("*Down", (*) => Send("{Blind}{s down}"), "On")
    Hotkey("*Down Up", (*) => Send("{Blind}{s Up}"), "On")
    Hotkey("*Left", (*) => Send("{Blind}{q down}"), "On")
    Hotkey("*Left Up", (*) => Send("{Blind}{q Up}"), "On")
    Hotkey("*Right", (*) => Send("{Blind}{d down}"), "On")
    Hotkey("*Right Up", (*) => Send("{Blind}{d Up}"), "On")
}

; fonction to remap hotkeys OFF
DisableSkyrimHotkeys() 
{
    global keysareenabled := false
    Hotkey("*Numpad1", (*) => Send("{Blind}{e down}"), "OFF")
    Hotkey("*Numpad1 Up", (*) => Send("{Blind}{e Up}"), "OFF")
    Hotkey("*Numpad2", (*) => Send("{Blind}{f down}"), "OFF")
    Hotkey("*Numpad2 Up", (*) => Send("{Blind}{f Up}"), "OFF")
    Hotkey("*Numpad3", (*) => Send("{Blind}{r down}"), "OFF")
    Hotkey("*Numpad3 Up", (*) => Send("{Blind}{r Up}"), "OFF")
    Hotkey("*Numpad4", (*) => Send("{Blind}{a down}"), "OFF")
    Hotkey("*Numpad4 Up", (*) => Send("{Blind}{a Up}"), "OFF")
    Hotkey("*Numpad5", (*) => Send("{Blind}{w down}"), "OFF")
    Hotkey("*Numpad5 Up", (*) => Send("{Blind}{w Up}"), "OFF")
    Hotkey("*Numpad6", (*) => Send("{Blind}{x down}"), "OFF")
    Hotkey("*Numpad6 Up", (*) => Send("{Blind}{x Up}"), "OFF")
    Hotkey("*Numpad8", (*) => Send("{Blind}{c down}"), "OFF")
    Hotkey("*Numpad8 Up", (*) => Send("{Blind}{c Up}"), "OFF")
    Hotkey("*Up", (*) => Send("{Blind}{z down}"), "OFF")
    Hotkey("*Up Up", (*) => Send("{Blind}{z Up}"), "OFF")
    Hotkey("*Down", (*) => Send("{Blind}{s down}"), "OFF")
    Hotkey("*Down Up", (*) => Send("{Blind}{s Up}"), "OFF")
    Hotkey("*Left", (*) => Send("{Blind}{q down}"), "OFF")
    Hotkey("*Left Up", (*) => Send("{Blind}{q Up}"), "OFF")
    Hotkey("*Right", (*) => Send("{Blind}{d down}"), "OFF")
    Hotkey("*Right Up", (*) => Send("{Blind}{d Up}"), "OFF")
}

Sleep 1000

; ------------ Mod Organizer launch ------------ v2
; check mod organizer path and if its already open then open it or ask user what to do
; IF YOU DONT USE MOD ORGANIZER DELETE THIS WHOLE SECTION
; Assumes script and modorganizer is in the Mods folder, change the path just below if you want
ModOrg := A_ScriptDir "\ModOrganizer.exe"
Loop
{
    if FileExist(ModOrg)
    {
        if !WinExist("ahk_exe ModOrganizer.exe")
        {
            Run ModOrg
            ;wait for modmanager to open correctlly
            Sleep 6000
        }
        break
    }
    if WinExist("ahk_exe ModOrganizer.exe")
    {
        break
    }
    PathtModNotFound := MsgBox("Mod Organizer not found at:`n" ModOrg, "Path not found","RetryCancel IconX")
        if (PathtModNotFound = "Retry")
        {
            Sleep 1000
            continue
        }

        Closescript := MsgBox("Close the script? (Yes) or skip this step? (No)", "Close the script?", "YesNo Icon?")
            if (Closescript = "Yes")
                ExitApp
            else
                break
}

Sleep 2000

; ---------- Launch skyrim ---------
; DELETE OR CHANGE THE SHORTCUT IF NOT USING LORERIM MODPACK
; stillAssumes script is in the Mods folder
loop
{
    if FileExist(ModOrg)
    {
        if !WinExist("ahk_exe SkyrimSE.exe")
        {
            Sleep 7000
            Run '"' ModOrg '" "moshortcut://:LoreRim"'
            ;wait for Skyrim to open correctlly
            Sleep 5000
        }
        break
    }
    if WinExist("ahk_exe SkyrimSE.exe")
    {
        break
    }
    PathtModNotFound := MsgBox("Cannot launch skyrim at:`n" ModOrg, "Path not found","RetryCancel IconX")
        if (PathtModNotFound = "Retry")
        {
            Sleep 1000
            continue
        }

        Closescript := MsgBox("Close the script? (Yes) or launch the game manually? (No)", "Close the script?", "YesNo Icon?")
            if (Closescript = "Yes")
                ExitApp
            else
                sleep 2000
                break
}

sleep 2000

; ---------- inform that the script is waiting for skyrim to opens and wait untill then ----------
MsgBox("The script is now waiting for skyrim to be opened`nnote that for the script to continue skyrim needs to be active (the window you are working on right now) at least one time`nalso note that this poppUp will close automatically after a short delay", "Arthiscript is now waiting", "OK Iconi T25")
loop
{
    IsSkyrimOpened1time := WinExist("ahk_exe SkyrimSE.exe") 
    IsSkyrimActive1time := WinActive("ahk_exe SkyrimSE.exe")

    if IsSkyrimOpened1time && IsSkyrimActive1time
    {
        break
    }  

    else
    {
        Sleep 2000
        continue
    }
    
}

; ---------- Fonction to check if skyrim is opened and the active window ----------
;*see list*
goto IsskyrimActiveTimer
IsskyrimActive:
IsskyrimActive() 
{
    IsSkyrimOpened := WinExist("ahk_exe SkyrimSE.exe")
    IsSkyrimActive := WinActive("ahk_exe SkyrimSE.exe")
    if IsSkyrimOpened && IsSkyrimActive
    {
        if !keysareenabled = true
        {
            EnableSkyrimHotkeys()
            if enablesound = true
            {
                SoundBeep 300, 100
                Sleep 55
                SoundBeep 400, 200
            }
           
        }
    }
    else
    {
        if !keysareenabled = false
        {
            DisableSkyrimHotkeys()
            if enablesound = true
            {
                SoundBeep 400, 200
                Sleep 55
                SoundBeep 300, 100
            }
        }
    }
}


; ---------- periodically check if Skyrim closed to prompt exit/sleep and stop the "is active monitoring" ----------
;*see list*
timerWasStopped := false
goto IssKyrimOpenedTimer
IsSkyrimOpened:
IsSkyrimOpened() 
{
    if !WinExist("ahk_exe SkyrimSE.exe")
    {
        SetTimer(IsskyrimActive, -50)
        global timerWasStopped := true
        result := MsgBox("Skyrim has closed.`nTerminate script (Yes) or sleep until Skyrim restarts (No)?", "Skyrim closed", "YesNo Icon?")
        if result = "Yes"
            ExitApp
        while !WinExist("ahk_exe SkyrimSE.exe") 
        {
            Sleep 2000
        }
    }
    if timerWasStopped = true
    {
        SetTimer(IsskyrimActive, 250)
        global timerWasStopped := false
    }

}
