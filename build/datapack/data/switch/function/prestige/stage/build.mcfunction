
#> switch:prestige/stage/build
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_0 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

scoreboard players set #wealth switch.data 0
scoreboard players set #upgrades switch.data 0
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:1}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:2}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:3}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:4}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:5}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:6}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:7}]
function switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:8}]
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

