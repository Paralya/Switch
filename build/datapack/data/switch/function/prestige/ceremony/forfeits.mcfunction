
#> switch:prestige/ceremony/forfeits
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_68 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1}] run function switch:prestige/stage/forfeit {slot:1}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2}] run function switch:prestige/stage/forfeit {slot:2}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3}] run function switch:prestige/stage/forfeit {slot:3}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=4}] run function switch:prestige/stage/forfeit {slot:4}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=5}] run function switch:prestige/stage/forfeit {slot:5}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=6}] run function switch:prestige/stage/forfeit {slot:6}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=7}] run function switch:prestige/stage/forfeit {slot:7}
execute unless entity @a[tag=switch.prestige.hero,scores={switch.prestige.slot=8}] run function switch:prestige/stage/forfeit {slot:8}
execute store result score #crowned switch.data run data get storage switch:prestige ceremony.heroes

