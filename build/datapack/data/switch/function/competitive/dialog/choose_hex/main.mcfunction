
#> switch:competitive/dialog/choose_hex/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_hex
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Malédiction"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Quel groupe maudire pendant 3 parties ?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Curse"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Which group do you curse for 3 games?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
function switch:competitive/objects/list_groups {base:750}
function switch:competitive/dialog/show

