
#> switch:competitive/dialog/profiles/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/config/save_profile
#			switch:competitive/config/overwrite_profile
#			switch:competitive/config/delete_profile
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Profils"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Un profil garde les réglages, les jeux et les maps, pas les groupes ni les points. En charger un remplace la configuration actuelle. 99 profils au maximum."}], "actions": [{"label": {"text": "Enregistrer sous ce nom", "color": "#2EFF8B"}, "width": 150, "action": {"type": "dynamic/run_command", "template": "/function switch:competitive/config/save_profile {name:\"$(name)\"}"}}, {"label": "Réglages d'origine", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 399"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}, "inputs": [{"type": "minecraft:text", "key": "name", "label": "Nom (24 caractères, sans guillemets)", "max_length": 24}]}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Profiles"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "A profile keeps the settings, the games and the maps, not the groups or the points. Loading one replaces the current configuration. 99 profiles at most."}], "actions": [{"label": {"text": "Save under this name", "color": "#2EFF8B"}, "width": 150, "action": {"type": "dynamic/run_command", "template": "/function switch:competitive/config/save_profile {name:\"$(name)\"}"}}, {"label": "Default settings", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 399"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}, "inputs": [{"type": "minecraft:text", "key": "name", "label": "Name (24 characters, no quotes)", "max_length": 24}]}

data modify storage switch:competitive temp.profiles set from storage switch:competitive profiles
scoreboard players set #item switch.competitive 300
execute if data storage switch:competitive temp.profiles[0] run function switch:competitive/dialog/profiles/add with storage switch:competitive temp.profiles[0]
function switch:competitive/dialog/show with storage switch:competitive

