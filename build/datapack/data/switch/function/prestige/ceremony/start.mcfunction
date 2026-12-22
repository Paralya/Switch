
#> switch:prestige/ceremony/start
#
# @within	switch:tick
#			switch:engine/start
#

execute in minecraft:overworld run forceload add -16 -64 15 -1
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/prepare
tag @a remove switch.prestige.hero
tag @r[tag=switch.prestige.pending] add switch.prestige.hero
scoreboard players set #ceremony_applied switch.data 0

scoreboard players operation #level switch.data = @a[tag=switch.prestige.hero,limit=1] switch.prestige
scoreboard players add #level switch.data 1
scoreboard players operation #level_bonus switch.data = #level switch.data
scoreboard players operation #level_bonus switch.data *= #20 switch.data
execute store result storage switch:prestige ceremony.rank int 1 run scoreboard players get #level switch.data
function switch:prestige/ceremony/colors with storage switch:prestige ceremony

tag @a[scores={switch.lang=0..},team=!switch.tutorial] add switch.prestige.viewer
posteffect add @a[tag=switch.prestige.viewer] switch:prestige/pull
stopsound @a[tag=switch.prestige.viewer]
execute as @a[tag=switch.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2
scoreboard players set #ceremony_step switch.data 0
scoreboard players set #ceremony_ticks switch.data 0
scoreboard players set #ceremony_active switch.data 1

