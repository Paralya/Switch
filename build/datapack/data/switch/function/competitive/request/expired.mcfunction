
#> switch:competitive/request/expired
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/request/accept
#			switch:competitive/request/refuse
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Cette demande n'est plus en attente", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "This request is no longer waiting", "color": "#FF3347"}

