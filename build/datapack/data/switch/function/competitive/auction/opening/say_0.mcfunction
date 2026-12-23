
#> switch:competitive/auction/opening/say_0
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/opening/title_0 [ as @a[tag=!detached] ]
#

title @s times 3 62 8
execute if score @s switch.lang matches 0 run title @s subtitle "Annule tous les votes d'un jeu"
execute if score @s switch.lang matches 1 run title @s subtitle "Cancels every vote of a game"
execute if score @s switch.lang matches 0 run title @s title {"text": "Collier d'immunité", "color": "#F4E3B8", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "Immunity necklace", "color": "#F4E3B8", "bold": true}

