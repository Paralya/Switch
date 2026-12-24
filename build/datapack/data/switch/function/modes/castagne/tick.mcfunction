
#> switch:modes/castagne/tick
#
# @within	switch:modes/castagne/calls/tick
#

scoreboard players add #castagne_ticks switch.data 1

function switch:modes/_common/pvp_arena/combat_tick

## End game
function switch:modes/_common/count_survivors
execute if score #castagne_seconds switch.data matches 1.. if score #remaining_players switch.data matches ..1 run function switch:modes/castagne/process_end
execute if score #remaining_time switch.data matches ..0 run function switch:modes/castagne/process_end

