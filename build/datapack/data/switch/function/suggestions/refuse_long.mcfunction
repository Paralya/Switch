
#> switch:suggestions/refuse_long
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/refuse
#

tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "10 pages au maximum, votre texte est gardé dans le livre"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "10 pages at most, your text is kept in the book"]

