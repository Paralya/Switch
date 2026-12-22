
#> switch:competitive/dialog/delete/texts
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/delete/main with storage switch:competitive temp
#
# @args		name (unknown)
#			trigger (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Supprimer le profil"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Le profil $(name) sera perdu."}], "actions": [{"label": {"text": "Supprimer", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(trigger)"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Annuler", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 14"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Delete the profile"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "The profile $(name) will be lost."}], "actions": [{"label": {"text": "Delete", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(trigger)"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Cancel", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 14"}}}

