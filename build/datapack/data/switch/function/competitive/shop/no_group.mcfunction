
#> switch:competitive/shop/no_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#			switch:competitive/stalls/line/main
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Vous n'avez pas de groupe dans cette session"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["You have no group in this session"]}]}

