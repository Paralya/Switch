
#> switch:prestige/ceremony/start
#
# @within	switch:tick
#			switch:engine/start
#

execute in minecraft:overworld run forceload add -16 -64 15 -1
tag @a remove switch.prestige.hero
tag @a[tag=switch.prestige.pending,sort=random,limit=8] add switch.prestige.hero
scoreboard players set #ceremony_applied switch.data 0

# The highest level gives the ceremony its colour and its light beams
scoreboard players set #heroes switch.data 0
scoreboard players set #level switch.data 0
scoreboard players set #mixed_levels switch.data 0
data modify storage switch:prestige ceremony set value {heroes:[]}
execute as @a[tag=switch.prestige.hero] run function switch:prestige/ceremony/enlist
scoreboard players operation #level_bonus switch.data = #level switch.data
scoreboard players operation #level_bonus switch.data *= #20 switch.data
execute store result storage switch:prestige ceremony.rank int 1 run scoreboard players get #level switch.data
execute store result score #crowned switch.data store result storage switch:prestige ceremony.count int 1 run scoreboard players get #heroes switch.data
function switch:prestige/ceremony/set_up with storage switch:prestige ceremony
data modify storage switch:prestige ceremony.heroes[0] merge from storage switch:prestige formation.places[0]
data modify storage switch:prestige ceremony.heroes[1] merge from storage switch:prestige formation.places[1]
data modify storage switch:prestige ceremony.heroes[2] merge from storage switch:prestige formation.places[2]
data modify storage switch:prestige ceremony.heroes[3] merge from storage switch:prestige formation.places[3]
data modify storage switch:prestige ceremony.heroes[4] merge from storage switch:prestige formation.places[4]
data modify storage switch:prestige ceremony.heroes[5] merge from storage switch:prestige formation.places[5]
data modify storage switch:prestige ceremony.heroes[6] merge from storage switch:prestige formation.places[6]
data modify storage switch:prestige ceremony.heroes[7] merge from storage switch:prestige formation.places[7]
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/prepare

tag @a[scores={switch.lang=0..},team=!switch.tutorial] add switch.prestige.viewer
tag @a[tag=switch.prestige.viewer,tag=switch.jump_timing,tag=!switch.prestige.hero,nbt={OnGround:false}] remove switch.prestige.viewer
posteffect add @a[tag=switch.prestige.viewer] switch:prestige/pull
stopsound @a[tag=switch.prestige.viewer]
execute as @a[tag=switch.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2
scoreboard players set #ceremony_step switch.data 0
scoreboard players set #ceremony_ticks switch.data 0
scoreboard players set #ceremony_active switch.data 1

