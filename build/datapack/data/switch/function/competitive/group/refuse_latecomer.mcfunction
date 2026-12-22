
#> switch:competitive/group/refuse_latecomer
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/group/add_by_host
#

dialog clear @s
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Les 24 groupes sont complets : ce joueur n'est pas ajouté."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The 24 groups are full: this player is not added."]

