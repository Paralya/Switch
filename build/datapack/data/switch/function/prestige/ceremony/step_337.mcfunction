
#> switch:prestige/ceremony/step_337
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound item.elytra.flying ambient @s ~ ~ ~ 0.35 0.8
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.7 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.8 0.5
scoreboard players add #ceremony_step switch.data 1

