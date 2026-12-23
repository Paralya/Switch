
#> switch:competitive/dialog/choose_curse/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_curse
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耤","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Vote négatif"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Quel vote rendre négatif ?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Le garder pour plus tard", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耤","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Negative vote"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Whose vote do you turn negative?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Keep it for later", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}
function switch:competitive/dialog/players/list_others {color:"yellow",base:600000}
function switch:competitive/dialog/show

