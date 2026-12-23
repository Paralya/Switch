
#> switch:competitive/auction/sale/say_0
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/sale/call_0 [ as @a[tag=!detached] ]
#

scoreboard players set @s switch.competitive.note 20
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Une fois...", "color": "#FFA600", "bold": true}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Going once...", "color": "#FFA600", "bold": true}

