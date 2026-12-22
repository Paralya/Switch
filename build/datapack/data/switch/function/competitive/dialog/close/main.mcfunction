
#> switch:competitive/dialog/close/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Fermer la session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Les groupes et les points seront perdus."}], "actions": [{"label": {"text": "Fermer la session", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 24"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Close the session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "The groups and the points will be lost."}], "actions": [{"label": {"text": "Close the session", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 24"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}

function switch:competitive/dialog/show with storage switch:competitive

