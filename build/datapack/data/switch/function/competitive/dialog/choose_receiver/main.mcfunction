
#> switch:competitive/dialog/choose_receiver/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_receiver
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Donner des ", "extra": ["Topaz", {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "À qui ? Ils iront à tout son groupe."}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "Give ", "extra": ["Topaz", {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "To whom? Their whole group receives them."}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 30"}}}
function switch:competitive/dialog/players/list_others {color:"yellow",base:500000}
function switch:competitive/dialog/show with storage switch:competitive

