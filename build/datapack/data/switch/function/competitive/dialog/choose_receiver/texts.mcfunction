
#> switch:competitive/dialog/choose_receiver/texts
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_receiver/main with storage switch:competitive temp.gift
#
# @args		left (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Donner des Topaz ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Un groupe peut donner jusqu'à 25% de ce qu'il possède entre deux parties"}, {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Il vous reste $(left)", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à donner. À qui ?"]}}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Give Topaz ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "A group can give up to 25% of what it has between two games"}, {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "You have $(left)", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left to give. To whom?"]}}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}

