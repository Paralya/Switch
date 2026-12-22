
#> switch:competitive/dialog/choose_halved/texts
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_halved/main with storage switch:competitive temp.shop
#
# @args		price_halve (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Votes divisés par 2"}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", "Pour quel jeu ?", " Prix : ", {"text": "$(price_halve)", "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Halved votes"}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", "For which game?", " Price: ", {"text": "$(price_halve)", "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}

