
#> switch:prestige/stage/build
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_2 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

scoreboard players set #wealth switch.data 0
scoreboard players set #upgrades switch.data 0
data modify storage switch:prestige ceremony.heroes set value []
execute if score #heroes switch.data matches 1 positioned ~0 ~ ~ rotated 0 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 2 positioned ~-0.7 ~ ~ rotated 0 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 2 positioned ~0.7 ~ ~ rotated 90 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 3 positioned ~-1.4 ~ ~ rotated 0 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 3 positioned ~0 ~ ~ rotated 90 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 3 positioned ~1.4 ~ ~ rotated 180 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 4 positioned ~-2.1 ~ ~ rotated 0 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 4 positioned ~-0.7 ~ ~ rotated 90 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 4 positioned ~0.7 ~ ~ rotated 180 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3},limit=1] run function switch:prestige/stage/set_down
execute if score #heroes switch.data matches 4 positioned ~2.1 ~ ~ rotated 270 0 as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=4},limit=1] run function switch:prestige/stage/set_down

execute positioned ~0 ~1 ~6 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~6 ~1 ~0 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-6 ~1 ~0 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~5 ~1 ~3 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-5 ~1 ~3 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~2 ~1 ~6 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~6 ~1 ~-2 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-3 ~1 ~6 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~7 ~1 ~1 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-7 ~1 ~1 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~5 ~1 ~-3 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~0 ~1 ~8 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~8 ~1 ~-1 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-8 ~1 ~0 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~7 ~1 ~6 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~1 ~1 ~7 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-5 ~1 ~5 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~9 ~1 ~0 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-10 ~1 ~0 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-1 ~1 ~7 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~10 ~1 ~-1 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~5 ~1 ~7 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~-6 ~1 ~2 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
execute positioned ~6 ~1 ~2 as @a[tag=switch.prestige.seated,tag=!switch.prestige.standing,limit=1] run function switch:prestige/stage/stand {tag:"crowd"}
tag @a remove switch.prestige.standing

