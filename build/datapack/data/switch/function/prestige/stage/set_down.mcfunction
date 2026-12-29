
#> switch:prestige/stage/set_down
#
# @executed	positioned ~0 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1]
#
# @within	switch:prestige/stage/build [ positioned ~0 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] ]
#			switch:prestige/stage/build [ positioned ~-0.7 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] ]
#			switch:prestige/stage/build [ positioned ~0.7 ~ ~ & rotated 90 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] ]
#			switch:prestige/stage/build [ positioned ~-1.4 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] ]
#			switch:prestige/stage/build [ positioned ~0 ~ ~ & rotated 90 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] ]
#			switch:prestige/stage/build [ positioned ~1.4 ~ ~ & rotated 180 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3},limit=1] ]
#			switch:prestige/stage/build [ positioned ~-2.1 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1] ]
#			switch:prestige/stage/build [ positioned ~-0.7 ~ ~ & rotated 90 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=2},limit=1] ]
#			switch:prestige/stage/build [ positioned ~0.7 ~ ~ & rotated 180 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=3},limit=1] ]
#			switch:prestige/stage/build [ positioned ~2.1 ~ ~ & rotated 270 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=4},limit=1] ]
#

function switch:prestige/stage/stand {tag:"body"}
scoreboard players operation @n[type=mannequin,distance=..0.1] switch.data = @s switch.prestige.slot
data modify storage switch:prestige hero set value {}
execute store result storage switch:prestige hero.slot int 1 run scoreboard players get @s switch.prestige.slot
data modify storage switch:prestige hero.name set from entity @n[type=mannequin,distance=..0.1] profile.name
data modify storage switch:prestige ceremony.heroes append from storage switch:prestige hero
scoreboard players operation #wealth switch.data += @s switch.money

# What they own, folded inside them until the relics function
function switch:prestige/take_stock
scoreboard players operation #upgrades switch.data += #owned switch.data
data modify storage switch:prestige relic set value {slot:0,yaw:0.0,height:0.35,icon:"switch:sapphire"}
execute if score #share switch.data matches -1.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:1,yaw:137.5,height:0.77,icon:"switch:sapphire"}
execute if score #share switch.data matches 0.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:2,yaw:275.0,height:1.19,icon:"switch:sapphire"}
execute if score #share switch.data matches 1.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:3,yaw:52.5,height:1.61,icon:"switch:sapphire"}
execute if score #share switch.data matches 2.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:4,yaw:190.0,height:2.03,icon:"switch:sapphire"}
execute if score #share switch.data matches 3.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:5,yaw:327.5,height:2.45,icon:"switch:sapphire"}
execute if score #share switch.data matches 4.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:6,yaw:105.0,height:0.35,icon:"switch:sapphire"}
execute if score #share switch.data matches 5.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:7,yaw:242.5,height:0.77,icon:"switch:sapphire"}
execute if score #share switch.data matches 6.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:8,yaw:20.0,height:1.19,icon:"switch:sapphire"}
execute if score #share switch.data matches 7.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:9,yaw:157.5,height:1.61,icon:"switch:sapphire"}
execute if score #share switch.data matches 8.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:10,yaw:295.0,height:2.03,icon:"switch:sapphire"}
execute if score #share switch.data matches 9.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:11,yaw:72.5,height:2.45,icon:"switch:sapphire"}
execute if score #share switch.data matches 10.. run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:12,yaw:210.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[0]
execute if score #share switch.data matches -1.. if data storage switch:prestige relics[0] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:13,yaw:347.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[1]
execute if score #share switch.data matches -1.. if data storage switch:prestige relics[1] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:14,yaw:125.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[2]
execute if score #share switch.data matches 0.. if data storage switch:prestige relics[2] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:15,yaw:262.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[3]
execute if score #share switch.data matches 0.. if data storage switch:prestige relics[3] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:16,yaw:40.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[4]
execute if score #share switch.data matches 1.. if data storage switch:prestige relics[4] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:17,yaw:177.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[5]
execute if score #share switch.data matches 1.. if data storage switch:prestige relics[5] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:18,yaw:315.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[6]
execute if score #share switch.data matches 2.. if data storage switch:prestige relics[6] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:19,yaw:92.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[7]
execute if score #share switch.data matches 2.. if data storage switch:prestige relics[7] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:20,yaw:230.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[8]
execute if score #share switch.data matches 3.. if data storage switch:prestige relics[8] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:21,yaw:7.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[9]
execute if score #share switch.data matches 3.. if data storage switch:prestige relics[9] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:22,yaw:145.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[10]
execute if score #share switch.data matches 4.. if data storage switch:prestige relics[10] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:23,yaw:282.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[11]
execute if score #share switch.data matches 4.. if data storage switch:prestige relics[11] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:24,yaw:60.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[12]
execute if score #share switch.data matches 5.. if data storage switch:prestige relics[12] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:25,yaw:197.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[13]
execute if score #share switch.data matches 5.. if data storage switch:prestige relics[13] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:26,yaw:335.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[14]
execute if score #share switch.data matches 6.. if data storage switch:prestige relics[14] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:27,yaw:112.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[15]
execute if score #share switch.data matches 6.. if data storage switch:prestige relics[15] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:28,yaw:250.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[16]
execute if score #share switch.data matches 7.. if data storage switch:prestige relics[16] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:29,yaw:27.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[17]
execute if score #share switch.data matches 7.. if data storage switch:prestige relics[17] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:30,yaw:165.0,height:0.35,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[18]
execute if score #share switch.data matches 8.. if data storage switch:prestige relics[18] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:31,yaw:302.5,height:0.77,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[19]
execute if score #share switch.data matches 8.. if data storage switch:prestige relics[19] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:32,yaw:80.0,height:1.19,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[20]
execute if score #share switch.data matches 9.. if data storage switch:prestige relics[20] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:33,yaw:217.5,height:1.61,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[21]
execute if score #share switch.data matches 9.. if data storage switch:prestige relics[21] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:34,yaw:355.0,height:2.03,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[22]
execute if score #share switch.data matches 10.. if data storage switch:prestige relics[22] run function switch:prestige/stage/relic with storage switch:prestige relic
data modify storage switch:prestige relic set value {slot:35,yaw:132.5,height:2.45,icon:"switch:sapphire"}
data modify storage switch:prestige relic.icon set from storage switch:prestige relics[23]
execute if score #share switch.data matches 10.. if data storage switch:prestige relics[23] run function switch:prestige/stage/relic with storage switch:prestige relic

