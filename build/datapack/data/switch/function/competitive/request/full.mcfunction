
#> switch:competitive/request/full
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/request/accept
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Votre groupe est déjà complet", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Your group is already full", "color": "#FF3347"}

