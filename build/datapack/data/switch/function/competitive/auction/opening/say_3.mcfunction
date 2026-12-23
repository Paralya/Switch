
#> switch:competitive/auction/opening/say_3
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/opening/title_3 [ as @a[tag=!detached] ]
#

title @s times 3 62 8
execute if score @s switch.lang matches 0 run title @s subtitle "Vos points x1.5 pendant 3 parties"
execute if score @s switch.lang matches 1 run title @s subtitle "Your points x1.5 for 3 games"
execute if score @s switch.lang matches 0 run title @s title {"text": "Bénédiction", "color": "#FFE04A", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "Blessing", "color": "#FFE04A", "bold": true}

