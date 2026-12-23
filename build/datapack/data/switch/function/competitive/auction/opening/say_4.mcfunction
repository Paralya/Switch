
#> switch:competitive/auction/opening/say_4
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/opening/title_4 [ as @a[tag=!detached] ]
#

title @s times 3 62 8
execute if score @s switch.lang matches 0 run title @s subtitle "Battez le boss, choisissez le prochain jeu"
execute if score @s switch.lang matches 1 run title @s subtitle "Beat the boss, choose the next game"
execute if score @s switch.lang matches 0 run title @s title {"text": "Coup d'État", "color": "#FF4D5E", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "Coup d'État", "color": "#FF4D5E", "bold": true}

