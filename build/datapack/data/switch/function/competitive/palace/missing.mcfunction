
#> switch:competitive/palace/missing
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/palace/copy
#

tellraw @s[scores={switch.lang=0}] [{"nbt": "ParalyaError", "storage": "switch:main", "interpret": true}, " La map de la session n'est pas là\nCollez sa schématique dans minecraft:overworld, en 0 101 -2000"]
tellraw @s[scores={switch.lang=1}] [{"nbt": "ParalyaError", "storage": "switch:main", "interpret": true}, " The map of the session is missing\nPaste its schematic in minecraft:overworld, at 0 101 -2000"]

