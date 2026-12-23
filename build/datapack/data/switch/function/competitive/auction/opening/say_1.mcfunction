
#> switch:competitive/auction/opening/say_1
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/opening/title_1 [ as @a[tag=!detached] ]
#

title @s times 3 62 8
execute if score @s switch.lang matches 0 run title @s subtitle "Prend 10 points à un autre groupe"
execute if score @s switch.lang matches 1 run title @s subtitle "Takes 10 points from another group"
execute if score @s switch.lang matches 0 run title @s title {"text": "Vol", "color": "#8CF03C", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "Theft", "color": "#8CF03C", "bold": true}

