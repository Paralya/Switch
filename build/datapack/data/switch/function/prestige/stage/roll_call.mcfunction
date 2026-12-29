
#> switch:prestige/stage/roll_call
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_487 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1}] run function switch:prestige/stage/forfeit {slot:1}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2}] run function switch:prestige/stage/forfeit {slot:2}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3}] run function switch:prestige/stage/forfeit {slot:3}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=4}] run function switch:prestige/stage/forfeit {slot:4}
scoreboard players set #heroes switch.data 0
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] store result score @s switch.data run scoreboard players add #heroes switch.data 1

