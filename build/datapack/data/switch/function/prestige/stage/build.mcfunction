
#> switch:prestige/stage/build
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_0 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @a[tag=switch.prestige.hero,limit=1] run function switch:prestige/stage/stand {tag:"body"}
data modify storage switch:prestige ceremony.name set from entity @e[type=mannequin,limit=1,tag=switch.prestige.body,distance=..48] profile.name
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

# What the hero owns, folded inside them until the relics function
execute as @a[tag=switch.prestige.hero,limit=1] run function switch:prestige/take_stock
data modify storage switch:prestige relic set value {yaw:0.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[0]
execute if data storage switch:prestige relics[0] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:137.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[1]
execute if data storage switch:prestige relics[1] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:275.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[2]
execute if data storage switch:prestige relics[2] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:52.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[3]
execute if data storage switch:prestige relics[3] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:190.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[4]
execute if data storage switch:prestige relics[4] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:327.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[5]
execute if data storage switch:prestige relics[5] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:105.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[6]
execute if data storage switch:prestige relics[6] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:242.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[7]
execute if data storage switch:prestige relics[7] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:20.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[8]
execute if data storage switch:prestige relics[8] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:157.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[9]
execute if data storage switch:prestige relics[9] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:295.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[10]
execute if data storage switch:prestige relics[10] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:72.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[11]
execute if data storage switch:prestige relics[11] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:210.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[12]
execute if data storage switch:prestige relics[12] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:347.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[13]
execute if data storage switch:prestige relics[13] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:125.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[14]
execute if data storage switch:prestige relics[14] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:262.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[15]
execute if data storage switch:prestige relics[15] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:40.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[16]
execute if data storage switch:prestige relics[16] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:177.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[17]
execute if data storage switch:prestige relics[17] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:315.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[18]
execute if data storage switch:prestige relics[18] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:92.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[19]
execute if data storage switch:prestige relics[19] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:230.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[20]
execute if data storage switch:prestige relics[20] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:7.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[21]
execute if data storage switch:prestige relics[21] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:145.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[22]
execute if data storage switch:prestige relics[22] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:282.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[23]
execute if data storage switch:prestige relics[23] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:60.0,height:0.35,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:197.5,height:0.77,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:335.0,height:1.19,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:112.5,height:1.61,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:250.0,height:2.03,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:27.5,height:2.45,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:165.0,height:0.35,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:302.5,height:0.77,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:80.0,height:1.19,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:217.5,height:1.61,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:355.0,height:2.03,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {yaw:132.5,height:2.45,icon:"switch:sapphire"}
function switch:prestige/stage/relic with storage switch:prestige relic

