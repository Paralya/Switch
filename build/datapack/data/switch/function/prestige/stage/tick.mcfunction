
#> switch:prestige/stage/tick
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/main [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] as @e[type=mannequin,tag=switch.prestige.crowd,distance=..48] run rotate @s facing ~ ~1.5 ~
execute if score #lift_left switch.data matches 1.. run function switch:prestige/stage/lift
execute if score #ceremony_applied switch.data matches 0 run return run function switch:prestige/stage/spin with storage switch:prestige stage

execute if score #badge_spin switch.data matches 1.. store result storage switch:prestige stage.badge_spin int 1 run scoreboard players get #badge_spin switch.data
execute if score #badge_spin switch.data matches 1.. as @e[type=item_display,tag=switch.prestige.badge,distance=..48] at @s run function switch:prestige/stage/spin_badge with storage switch:prestige stage
scoreboard players remove #badge_spin switch.data 3
execute as @e[type=item_display,tag=switch.prestige.gem,distance=..48] at @s run rotate @s ~4 ~

