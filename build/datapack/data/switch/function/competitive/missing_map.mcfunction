
#> switch:competitive/missing_map
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/open
#

tellraw @s[scores={switch.lang=0}] [{"nbt": "ParalyaError", "storage": "switch:main", "interpret": true}, " La map de la session n'est pas là : redémarrez le serveur pour créer sa dimension, puis collez la schématique en 0 101 0."]
tellraw @s[scores={switch.lang=1}] [{"nbt": "ParalyaError", "storage": "switch:main", "interpret": true}, " The map of the session is missing: restart the server to create its dimension, then paste the schematic at 0 101 0."]

