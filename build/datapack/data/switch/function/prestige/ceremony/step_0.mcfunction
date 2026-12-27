
#> switch:prestige/ceremony/step_0
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.viewer,tag=switch.jump_timing,tag=!switch.prestige.hero,nbt={OnGround:false}] run function switch:prestige/ceremony/viewer/leave
execute as @a[tag=switch.prestige.viewer] at @s run function switch:prestige/ceremony/viewer/seat
posteffect add @a[tag=switch.prestige.seated] switch:prestige/opening
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/build

scoreboard players add #ceremony_step switch.data 1

