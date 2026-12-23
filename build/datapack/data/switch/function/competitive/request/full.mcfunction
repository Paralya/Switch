
#> switch:competitive/request/full
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/request/accept
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Votre groupe est déjà complet"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Your group is already full"]}]}

