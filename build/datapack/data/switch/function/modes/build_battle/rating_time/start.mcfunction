
#> switch:modes/build_battle/rating_time/start
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/building_time/second
#

# Change game state, with two seconds left to end the game if no builder is there to be rated
scoreboard players set #build_battle_state switch.data 2
scoreboard players set #remaining_time switch.data 2
schedule function switch:modes/build_battle/rating_time/find_player 1t replace
execute as @a[tag=!detached] at @s run playsound block.anvil.destroy ambient @s
execute as @a[tag=!detached] run function switch:cosmetics/hats/clear_inventory

# Tag every players to be able to rate their build
scoreboard players set @a[scores={switch.temp.id=0..}] switch.temp.to_rate 1

# Tellraw start + playsound
function switch:modes/build_battle/translations/rating_time/start

