
#> switch:competitive/shop/not_open
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#			switch:competitive/stalls/line/main
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["La boutique ouvre au lancement de la session"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["The shop opens when the session starts"]}]}

