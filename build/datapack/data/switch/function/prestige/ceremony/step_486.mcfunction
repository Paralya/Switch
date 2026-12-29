
#> switch:prestige/ceremony/step_486
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound item.trident.thunder ambient @s ~ ~ ~ 0.7 0.8
execute as @a[tag=switch.prestige.seated] at @s run playsound item.totem.use ambient @s ~ ~ ~ 0.6 1
execute as @a[tag=switch.prestige.seated] at @s run playsound switch:explosion ambient @s ~ ~ ~ 0.7 0.5
scoreboard players add #ceremony_step switch.data 1

