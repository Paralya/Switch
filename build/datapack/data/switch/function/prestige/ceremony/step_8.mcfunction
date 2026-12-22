
#> switch:prestige/ceremony/step_8
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound entity.warden.heartbeat ambient @s ~ ~ ~ 1 0.8
execute as @a[tag=switch.prestige.seated] at @s run playsound entity.breeze.wind_burst ambient @s ~ ~ ~ 0.4 0.5
execute as @a[tag=switch.prestige.seated] at @s run playsound item.bundle.drop_contents ambient @s ~ ~ ~ 1 0.8
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.didgeridoo ambient @s ~ ~ ~ 1 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.55 0.7937
scoreboard players add #ceremony_step switch.data 1

