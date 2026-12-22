
#> switch:competitive/shop/not_open
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "La boutique ouvre au lancement de la session", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "The shop opens when the session starts", "color": "#FF3347"}

