
#> switch:competitive/squads/brief
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/squads/begin/castagne {fr:"Le dernier groupe en vie gagne",en:"The last group alive wins"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/pillars_of_fortune {fr:"Le dernier groupe en vie gagne",en:"The last group alive wins"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/sus_ouistiti {fr:"Le dernier groupe en vie gagne",en:"The last group alive wins"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/thunder_spear {fr:"Vos kills comptent ensemble",en:"Your kills count together"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/one_shot {fr:"Vos kills comptent ensemble",en:"Your kills count together"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/snowball_painter {fr:"Vous peignez de la même couleur",en:"You paint with the same color"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/minigolf {fr:"Une seule balle, vous jouez chacun votre tour",en:"A single ball, and you play in turn"} [ as @a[tag=!detached] ]
#			switch:competitive/squads/begin/race {fr:"Vous changez de pilote à chaque point de passage",en:"You change drivers at every checkpoint"} [ as @a[tag=!detached] ]
#
# @args		fr (string)
#			en (string)
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
tag @s add switch.competitive.me
execute store success score #has_mates switch.competitive if entity @a[tag=!detached,tag=!switch.competitive.me,predicate=switch:competitive/same_group]
$execute if score #has_mates switch.competitive matches 1 run tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Partie en groupe avec ", {"selector": "@a[tag=!detached,tag=!switch.competitive.me,predicate=switch:competitive/same_group]", "color": "#FFE60A"}, "\n$(fr)"]
$execute if score #has_mates switch.competitive matches 1 run tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Group game with ", {"selector": "@a[tag=!detached,tag=!switch.competitive.me,predicate=switch:competitive/same_group]", "color": "#FFE60A"}, "\n$(en)"]
$execute if score #has_mates switch.competitive matches 0 run tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Partie en groupe, vous êtes seul dans le vôtre\n$(fr)"]
$execute if score #has_mates switch.competitive matches 0 run tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Group game, you are alone in yours\n$(en)"]
tag @s remove switch.competitive.me

