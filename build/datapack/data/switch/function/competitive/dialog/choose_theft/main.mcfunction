
#> switch:competitive/dialog/choose_theft/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_theft
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Vol"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "À quel groupe prendre des points ?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Theft"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Which group do you take points from?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
function switch:competitive/objects/list_groups {base:700}
function switch:competitive/dialog/show

