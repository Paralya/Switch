
#> switch:competitive/config/refuse_profile
#
# @within	switch:competitive/config/save_profile
#

dialog clear @s
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Il y a déjà 99 profils : supprimez-en un d'abord."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "There are already 99 profiles: delete one first."]

