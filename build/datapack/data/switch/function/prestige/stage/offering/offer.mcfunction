
#> switch:prestige/stage/offering/offer
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_7 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

item replace entity @e[type=mannequin,tag=switch.prestige.body,distance=..48] weapon.mainhand with crossbow[charged_projectiles=[{id:"minecraft:arrow"}],item_model="minecraft:air"]
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 180 25
execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run summon item_display ~0 ~1.22 ~-0.72 {Tags:["switch.prestige.stage","switch.prestige.gift"],Rotation:[0f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0.55f,0.55f,0.55f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

