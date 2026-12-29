
#> switch:suggestions/list/texts_waiting
#
# @within	switch:suggestions/list/main with storage switch:suggestions view
#
# @args		waiting (unknown)
#			done (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Suggestions des joueurs"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Tout est traité, bravo", "color": "#D5DCE6"}}], "actions": [{"label": {"text": "À traiter  ", "color": "#FFE60A", "bold": true, "extra": [{"text": "$(waiting)", "color": "#E4ECF7"}]}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 1"}}, {"label": {"text": "✔ Faites  ", "color": "#D5DCE6", "extra": [{"text": "$(done)", "color": "#E4ECF7"}]}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 2"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Fermer", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 3"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:suggestions dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Suggestions of the players"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Nothing left to read, well done", "color": "#D5DCE6"}}], "actions": [{"label": {"text": "Waiting  ", "color": "#FFE60A", "bold": true, "extra": [{"text": "$(waiting)", "color": "#E4ECF7"}]}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 1"}}, {"label": {"text": "✔ Done  ", "color": "#D5DCE6", "extra": [{"text": "$(done)", "color": "#E4ECF7"}]}, "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 2"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Close", "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set 3"}}}
execute if score @s switch.lang matches 0 run execute unless data storage switch:suggestions view{waiting:0} run data modify storage switch:suggestions dialog.body[0].contents.text set value "Survolez une suggestion pour l'aperçu, cliquez pour l'ouvrir"
execute if score @s switch.lang matches 1 run execute unless data storage switch:suggestions view{waiting:0} run data modify storage switch:suggestions dialog.body[0].contents.text set value "Hover a suggestion for a preview, click to open it"

