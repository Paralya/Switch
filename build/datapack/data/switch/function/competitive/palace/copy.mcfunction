
#> switch:competitive/palace/copy
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/open
#

execute in minecraft:overworld run forceload add 0 -1989
execute store success score #copied switch.competitive in minecraft:overworld unless block 0 100 -1989 air
execute in minecraft:overworld run forceload remove 0 -1989
execute if score #copied switch.competitive matches 0 run return run function switch:competitive/palace/missing
function switch:maps/survival/competitive_palace/regenerate
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "La map de la session se construit\nRouvrez la session dans 40s"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The map of the session is being built\nOpen the session again in 40s"]

