
#> switch:modes/one_shot/tick
#
# @within	switch:modes/one_shot/calls/tick
#

scoreboard players add #one_shot_ticks switch.data 1

# Prevent drop
execute as @e[type=item,tag=!switch.checked] run function switch:modes/one_shot/no_drop

# Custom Saturation & Mort
effect give @a[tag=!detached,gamemode=!spectator,predicate=!switch:has_full_food] saturation 1 0 true
function switch:utils/on_death_run_function {function:"switch:modes/one_shot/death"}
execute unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,scores={switch.temp.streak=5..}] only switch:visible/85

# Kill arrows that are in ground
kill @e[type=arrow,nbt={inGround:1b}]

## Dynamic spawn marker for respawn system (Always spawn new marker and kill the worst one)
execute if score #spread_found switch.data matches 1 if score #respawn_marker_count switch.data matches ..8 summon marker run function switch:modes/one_shot/respawn/spawn_marker
execute if score #respawn_marker_count switch.data matches 9.. run function switch:modes/one_shot/respawn/kill_worst_marker

## Détection de fin de partie
execute if score #winner switch.data matches 0 as @a[tag=!detached] if score @s switch.temp.kills >= #goal switch.data run scoreboard players set #winner switch.data 1
execute if score #winner switch.data matches 1 run return run function switch:modes/one_shot/process_end
execute if score #remaining_time switch.data matches ..0 run function switch:modes/one_shot/process_end

