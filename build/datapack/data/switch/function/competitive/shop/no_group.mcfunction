
#> switch:competitive/shop/no_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Vous n'avez pas de groupe dans cette session", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "You have no group in this session", "color": "#FF3347"}

