
#> switch:player/translations/trigger_coupdetat_too_poor
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/coupdetat/action
#

# French
tellraw @s[scores={switch.lang=0}] [{"nbt":"ParalyaError","storage":"switch:main","interpret":true},{"text":" Un coup d'état coûte 100"},{"nbt":"SapphireFR","storage":"switch:main","interpret":true},{"text":" et vous en avez "},{"score":{"name":"@s","objective":"switch.money"}},{"nbt":"SapphireFR","storage":"switch:main","interpret":true}]

# English
tellraw @s[scores={switch.lang=1}] [{"nbt":"ParalyaError","storage":"switch:main","interpret":true},{"text":" A coup d'état costs 100"},{"nbt":"SapphireEN","storage":"switch:main","interpret":true},{"text":" and you have "},{"score":{"name":"@s","objective":"switch.money"}},{"nbt":"SapphireEN","storage":"switch:main","interpret":true}]

