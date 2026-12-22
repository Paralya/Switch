
#> switch:prestige/ceremony/step_100
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound entity.player.levelup ambient @s ~ ~ ~ 0.8 1
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 1.1892
scoreboard players add #ceremony_step switch.data 1

