
#> switch:competitive/dialog/players/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/group/remove_by_host
#			switch:competitive/group/add_by_host
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "Joueurs et groupes", "color": "#FFA600", "bold": true}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "En rouge : retirer ce joueur de la session. En vert : l'ajouter, dans un groupe incomplet s'il y en a un."}, {"type": "minecraft:plain_message", "width": 400, "contents": "24 groupes au maximum. Un joueur déconnecté garde ses points, un groupe vidé perd les siens."}], "actions": [{"label": {"text": "Actualiser", "color": "#AEBBD0"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 15"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "Players and groups", "color": "#FFA600", "bold": true}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Red: remove this player from the session. Green: add them, to an incomplete group if there is one."}, {"type": "minecraft:plain_message", "width": 400, "contents": "24 groups at most. A disconnected player keeps their points, an emptied group loses its own."}], "actions": [{"label": {"text": "Refresh", "color": "#AEBBD0"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 15"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}

data modify storage switch:competitive temp.members set from storage switch:competitive members
execute if data storage switch:competitive temp.members[0] run function switch:competitive/dialog/players/add_member with storage switch:competitive temp.members[0]
execute if score #state switch.competitive matches 2 as @a[scores={switch.lang=0..},team=!switch.tutorial] unless score @s switch.competitive.group matches 1.. run function switch:competitive/dialog/players/add_newcomer
function switch:competitive/dialog/show with storage switch:competitive

