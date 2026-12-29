
#> switch:prestige/ceremony/step_471
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.beacon.deactivate ambient @s ~ ~ ~ 1 0.5
scoreboard players add #ceremony_step switch.data 1

