
#> switch:prestige/stage/mirror/rise
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_349 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute positioned ~ ~7 ~ run function switch:prestige/stage/line_up
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 180 -64
item replace entity @e[type=mannequin,tag=switch.prestige.body,distance=..48] weapon.mainhand with crossbow[charged_projectiles=[{id:"minecraft:arrow"}],item_model="minecraft:air"]
data modify storage switch:prestige stage.spin set value 8
scoreboard players set #lift_left switch.data 80

