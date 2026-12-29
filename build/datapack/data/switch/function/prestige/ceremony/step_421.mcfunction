
#> switch:prestige/ceremony/step_421
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.7 1.5874
scoreboard players add #ceremony_step switch.data 1

