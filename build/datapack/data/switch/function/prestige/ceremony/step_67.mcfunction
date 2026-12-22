
#> switch:prestige/ceremony/step_67
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound entity.generic.explode ambient @s ~ ~ ~ 0.7 0.5
execute as @a[tag=switch.prestige.seated] at @s run playsound item.trident.thunder ambient @s ~ ~ ~ 0.7 0.8
execute as @a[tag=switch.prestige.seated] at @s run playsound item.totem.use ambient @s ~ ~ ~ 0.6 1
scoreboard players add #ceremony_step switch.data 1

