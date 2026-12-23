
#> switch:competitive/request/expired
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/request/accept
#			switch:competitive/request/refuse
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Cette demande n'est plus en attente"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["This request is no longer waiting"]}]}

