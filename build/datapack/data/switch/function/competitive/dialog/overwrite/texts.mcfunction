
#> switch:competitive/dialog/overwrite/texts
#
# @within	switch:competitive/dialog/overwrite/main with storage switch:competitive temp
#
# @args		name (unknown)
#			trigger (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Remplacer le profil"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Le profil $(name) existe déjà. Son contenu sera remplacé par la configuration actuelle."}], "actions": [{"label": {"text": "Remplacer", "color": "#FFB0B0"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(trigger)"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Annuler", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 14"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Replace the profile"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "The profile $(name) already exists. The current configuration will replace its content."}], "actions": [{"label": {"text": "Replace", "color": "#FFB0B0"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(trigger)"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Cancel", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 14"}}}

