
#> switch:suggestions/read/texts_deleting
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:suggestions/read/main with storage switch:suggestions view
#
# @args		n (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [""]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", {"object": "player", "player": {"name": ""}}, "  ", {"text": "", "color": "#00E5FF"}, {"text": "   #$(n)", "color": "#D5DCE6"}]}], "actions": [{"label": {"text": "✘ Supprimer pour de bon", "color": "#FFB0B0", "bold": true}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)4"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Annuler", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)0"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [""]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", {"object": "player", "player": {"name": ""}}, "  ", {"text": "", "color": "#00E5FF"}, {"text": "   #$(n)", "color": "#D5DCE6"}]}], "actions": [{"label": {"text": "✘ Delete for good", "color": "#FFB0B0", "bold": true}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)4"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Cancel", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)0"}}}

