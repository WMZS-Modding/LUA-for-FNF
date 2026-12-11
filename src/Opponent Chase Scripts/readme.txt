General script instruction:
How to use the scripts: Rename one of the TXT files to LUA (Note: don't run all 4 scripts at the same time, they will cause severe conflicts).

1. OpponentChase: Only player's icon was being moved to the end of the healthbar (right)
2. OpponentChaseFlip: Same as "OpponentChase", but the healthbar was being flipped
3. PlayerRun: Only opponent's icon was being moved to the end of the healthbar (left)
4. PlayerRunFlip: Same as "PlayerRun", but the healthbar was being flipped

If you still want to rename the 4 TXT files to LUA, you can do it but you should put them individually in the "mods/data/[song_name]" folder

Event script instruction:
How to use "OpponentChaseEvent" and "PlayerRunEvent":
1. First, in the chart editor, put one of the custom events
2. Then, you choose one of Value 1 or Value 2:
- OpponentChaseEvent:
+ If Value 1 = true/false, it'll activate like OpponentChase/deactivate and restore default
+ If Value 2 = true/false, it'll activate like OpponentChaseFlip/deactivate and restore default
- PlayerRunEvent:
+ If Value 1 = true/false, it'll activate like PlayerRun/deactivate and restore default
+ If Value 2 = true/false, it'll activate like PlayerRunFlip/deactivate and restore default

Note: Please choose one of the custom events and values, don't activate all events values, it'll conflicts