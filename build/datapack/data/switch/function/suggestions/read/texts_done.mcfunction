
#> switch:suggestions/read/texts_done
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:suggestions/read/main with storage switch:suggestions view
#
# @args		n (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [""]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", {"object": "player", "player": {"name": ""}}, "  ", {"text": "", "color": "#00E5FF"}, {"text": "   #$(n)", "color": "#D5DCE6"}]}], "actions": [{"label": {"text": "À refaire", "color": "#FFE60A"}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)2"}}, {"label": {"text": "✘ Supprimer", "color": "#FFB0B0"}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)3"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 2"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [""]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", {"object": "player", "player": {"name": ""}}, "  ", {"text": "", "color": "#00E5FF"}, {"text": "   #$(n)", "color": "#D5DCE6"}]}], "actions": [{"label": {"text": "To do again", "color": "#FFE60A"}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)2"}}, {"label": {"text": "✘ Delete", "color": "#FFB0B0"}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)3"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 2"}}}

