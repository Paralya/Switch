
#> switch:competitive/auction/opening/say_2
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/opening/title_2 [ as @a[tag=!detached] ]
#

title @s times 3 62 8
execute if score @s switch.lang matches 0 run title @s subtitle "-2 points par défaite d'un groupe, 3 parties"
execute if score @s switch.lang matches 1 run title @s subtitle "-2 points per loss of a group, 3 games"
execute if score @s switch.lang matches 0 run title @s title {"text": "Malédiction", "color": "#B56BFF", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "Curse", "color": "#B56BFF", "bold": true}

