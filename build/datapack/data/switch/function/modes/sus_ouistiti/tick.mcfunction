
#> switch:modes/sus_ouistiti/tick
#
# @within	switch:modes/sus_ouistiti/calls/tick
#

# Deaths, checked for lava before the shared tick handles the ones left
function switch:utils/on_death_run_function {function:"switch:modes/sus_ouistiti/death"}
function switch:modes/_common/pvp_arena/combat_tick

# A golden apple for each kill
execute as @a[tag=!detached,gamemode=adventure,scores={switch.temp.kill=1..}] run give @s golden_apple
scoreboard players remove @a[scores={switch.temp.kill=1..}] switch.temp.kill 1

# Never more than the two rockets of the start, even with one picked up from a dead player
execute as @a[tag=!detached,gamemode=adventure] store result score @s switch.temp.fireworks_held run clear @s firework_rocket 0
execute as @a[tag=!detached,gamemode=adventure,scores={switch.temp.fireworks_held=3..}] run clear @s firework_rocket 1

## End game
function switch:modes/_common/count_survivors
execute if score #sus_ouistiti_seconds switch.data matches 1.. if score #remaining_players switch.data matches ..1 run function switch:modes/sus_ouistiti/process_end
execute if score #remaining_time switch.data matches ..0 run function switch:modes/sus_ouistiti/process_end

