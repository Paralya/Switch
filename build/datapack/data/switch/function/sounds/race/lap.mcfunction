
#> switch:sounds/race/lap
#
# @executed	at @s
#
# @within	switch:modes/race/checkpoints/player_in [ at @s ]
#

playsound block.note_block.bell ambient @s ~ ~ ~ 0.8 0.7071
playsound block.note_block.bell ambient @s ~ ~ ~ 0.8 0.8909
playsound block.note_block.bell ambient @s ~ ~ ~ 0.8 1.0595
playsound block.note_block.bell ambient @s ~ ~ ~ 0.8 1.4142
execute if score @s switch.lap > #total_laps switch.data run return run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
playsound item.goat_horn.sound.1 ambient @s ~ ~ ~ 0.5 1
execute if score @s switch.lap = #total_laps switch.data run playsound block.bell.use ambient @s ~ ~ ~ 1 1.2

