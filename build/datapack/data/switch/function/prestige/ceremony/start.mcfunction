
#> switch:prestige/ceremony/start
#
# @within	switch:tick
#			switch:engine/start
#

execute in minecraft:overworld run forceload add -16 -64 15 -1
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/prepare
scoreboard players set #ceremony_applied switch.data 0

# The lowest level asked for, and everyone who is about to reach it
tag @a remove switch.prestige.hero
scoreboard players set #heroes switch.data 0
scoreboard players set #level switch.data 10
scoreboard players operation #level switch.data < @a[tag=switch.prestige.pending] switch.prestige
execute as @a[tag=switch.prestige.pending,sort=random] if score @s switch.prestige = #level switch.data run function switch:prestige/ceremony/enlist
scoreboard players add #level switch.data 1

scoreboard players operation #share switch.data = #level switch.data
scoreboard players add #share switch.data 1
scoreboard players operation #share switch.data /= #heroes switch.data
scoreboard players remove #share switch.data 1
scoreboard players operation #level_bonus switch.data = #level switch.data
scoreboard players operation #level_bonus switch.data *= #20 switch.data
execute store result storage switch:prestige ceremony.rank int 1 run scoreboard players get #level switch.data
execute store result storage switch:prestige ceremony.count int 1 run scoreboard players get #heroes switch.data
function switch:prestige/ceremony/colors with storage switch:prestige ceremony

tag @a[scores={switch.lang=0..},team=!switch.tutorial] add switch.prestige.viewer
tag @a[tag=switch.prestige.viewer,tag=switch.jump_timing,tag=!switch.prestige.hero,nbt={OnGround:false}] remove switch.prestige.viewer
scoreboard players set #ceremony_step switch.data 0
scoreboard players set #ceremony_ticks switch.data 0
scoreboard players set #ceremony_active switch.data 1
execute as @a[tag=switch.prestige.viewer] at @s unless dimension minecraft:overworld run scoreboard players set #ceremony_ticks switch.data -60

