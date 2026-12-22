
#> switch:engine/signals/tick
#
# @within	switch:tick
#

# Count real game ticks since the game started (gates the per-second signal, see signals/second)
scoreboard players add #game_ticks switch.data 1
execute if score #state switch.competitive matches 2 run function switch:competitive/points/tick

# Launch tick signal, or the end of the game once the mode started it: its tick no longer runs then
data modify storage switch:main input set value {id:""}
data modify storage switch:main input.id set from storage switch:main current_game
execute if score #end_staged switch.data matches 1 run return run function switch:modes/_common/process_end/stage with storage switch:main input
function switch:engine/signals/macro_tick with storage switch:main input

