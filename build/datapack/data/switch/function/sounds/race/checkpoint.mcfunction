
#> switch:sounds/race/checkpoint
#
# @executed	at @s
#
# @within	switch:modes/race/checkpoints/player_in [ at @s ]
#

scoreboard players operation #climb switch.data = @s switch.checkpoint
scoreboard players operation #climb switch.data *= #10 switch.data
scoreboard players operation #climb switch.data /= #total_checkpoints switch.data
execute if score #climb switch.data matches 0 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 0.5297
execute if score #climb switch.data matches 1 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 0.5946
execute if score #climb switch.data matches 2 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 0.7071
execute if score #climb switch.data matches 3 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 0.7937
execute if score #climb switch.data matches 4 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 0.8909
execute if score #climb switch.data matches 5 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 1.0595
execute if score #climb switch.data matches 6 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 1.1892
execute if score #climb switch.data matches 7 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 1.4142
execute if score #climb switch.data matches 8 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 1.5874
execute if score #climb switch.data matches 9 run playsound block.note_block.bell ambient @s ~ ~ ~ 1 1.7818

