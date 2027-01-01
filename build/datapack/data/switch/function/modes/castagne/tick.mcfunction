
#> switch:modes/castagne/tick
#
# @within	switch:modes/castagne/calls/tick
#

scoreboard players add #castagne_ticks switch.data 1

function switch:modes/_common/pvp_arena/combat_tick

# Advancement: two kills within 10 seconds
execute unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,scores={switch.temp.kill=1..,switch.temp.cooldown_kill=1..}] only switch:visible/9
scoreboard players set @a[tag=!detached,scores={switch.temp.kill=1..}] switch.temp.cooldown_kill 200
scoreboard players remove @a[tag=!detached,scores={switch.temp.kill=1..}] switch.temp.kill 1
scoreboard players remove @a[tag=!detached,scores={switch.temp.cooldown_kill=1..}] switch.temp.cooldown_kill 1

## End game
function switch:modes/_common/count_survivors
execute if score #castagne_seconds switch.data matches 1.. if score #remaining_players switch.data matches ..1 run function switch:modes/castagne/process_end
execute if score #remaining_time switch.data matches ..0 run function switch:modes/castagne/process_end

