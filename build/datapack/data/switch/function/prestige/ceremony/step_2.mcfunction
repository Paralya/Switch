
#> switch:prestige/ceremony/step_2
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.viewer,tag=switch.jump_timing,tag=!switch.prestige.hero,nbt={OnGround:false}] run function switch:prestige/ceremony/viewer/leave
posteffect remove @a[tag=switch.prestige.viewer] switch:prestige/pull
execute as @a[tag=switch.prestige.viewer,tag=!switch.prestige.seated] at @s run function switch:prestige/ceremony/viewer/seat
execute in minecraft:overworld run tp @a[tag=switch.prestige.seated] 2.74 81.34 -7.01 16.61 50.0
function switch:prestige/ceremony/viewer/opening with storage switch:prestige ceremony
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/build

scoreboard players add #ceremony_step switch.data 1

