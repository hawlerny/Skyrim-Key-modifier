# Skyrim-Key-modifier

A skyrim AutoHotkey script that lets u change your keybinds as you please. it deactivates itself dynamically when your not focusing the game

its very simple, the script is commented so just read them if you want to know how it works but here is the explanation still.



place the script in the mods folder where modorganizer is:
<img width="657" height="998" alt="path" src="https://github.com/user-attachments/assets/bf15b854-2569-46e3-88a2-24cde411711f" />


IF YOU ARE NOT USING THE LORERIM MODPACK DELETE LINE 188 TO 224

IF NOT USING MODORGANIZER AT ALL DELETE LINE 151 TO 224

---------------------------------------------------------------

how to change the keybinds:

at line 70 delete the actual keybinds then paste:

Hotkey("*YOURKEYNAME", (*) => Send("{Blind}{THEKEYNAMETOEMULATE down}"), "OFF")

Hotkey("*YOURKEYNAME Up", (*) => Send("{Blind}{THEKEYNAMETOEMULATE Up}"), "OFF")


then replace YOURKEYNAME by the key you want to press and THEKEYNAMETOEMULATE by the key you want the game to think you pressed.
<img width="1164" height="889" alt="step 1" src="https://github.com/user-attachments/assets/43f7f820-3e08-4fda-a5f7-8be767b0c078" />

then just copy the keys you made and paste them in the two folowing functions:
<img width="871" height="1224" alt="Step 2" src="https://github.com/user-attachments/assets/5030fa51-4911-4102-bccc-09d6b695b54d" />
dont forget to change OFF by On in the first fonction at the end of each line !

ENJOY!

ps: no licence no nothing, do whatever you want, maybe just try to reach out to show me what you did if its interesting (:
