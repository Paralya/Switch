
#> switch:competitive/squads/turns/leave_out
#
# @within	switch:competitive/squads/turns/pass
#

tag @s add switch.absent
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ne touche à rien, son tour passe\nUne touche de déplacement suffit pour revenir"]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " is away, so their turn passes\nAny movement key brings them back"]

