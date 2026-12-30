
#> switch:modes/build_battle/tick
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/calls/tick [ in switch:build_battle ]
#

scoreboard players add #build_battle_ticks switch.data 1

## Global tick
# One plot gets its frame put back every PLOT_REPAIR_PERIOD ticks
scoreboard players add #build_battle_repair switch.data 1
execute if score #build_battle_repair switch.data matches 4.. run scoreboard players set #build_battle_repair switch.data 0
execute if score #build_battle_repair switch.data matches 0 as @e[type=marker,tag=switch.build_battle_marker,sort=random,limit=1] at @s run function switch:modes/build_battle/repair_plot

# For each marker, watch the ground and the mob cap
execute as @e[type=marker,tag=switch.build_battle_marker,sort=random,limit=5] at @s run function switch:modes/build_battle/tick_marker

# While people are voting, display the themes in inventory and check their votes
execute if score #build_battle_state switch.data matches 0 run kill @e[type=item,distance=0..]
execute if score #build_battle_state switch.data matches 0 as @a[tag=!detached] if items entity @s inventory.* * run function switch:modes/build_battle/preparation/check_player_vote
execute if score #build_battle_state switch.data matches 0 as @a[tag=!detached] in switch:build_battle run function switch:modes/build_battle/preparation/display_themes

# Count the votes for more time
execute if score #build_battle_state switch.data matches 1 as @a[tag=!detached,scores={switch.temp.theme_vote=1}] at @s run function switch:modes/build_battle/building_time/vote_more_time

# Check players that voted during rating time
execute if score #build_battle_state switch.data matches 2 as @a[tag=!detached,scores={switch.right_click=1..}] at @s run function switch:modes/build_battle/rating_time/right_click

# Kill unexpected entities
kill @e[type=end_crystal]
kill @e[type=ender_pearl]
kill @e[type=enderman]
kill @e[type=fireball]
kill @e[type=wither]
kill @e[type=allay]
kill @e[type=vex]
kill @e[type=tnt]

## End game
execute if score #process_end switch.data matches 1.. run function switch:modes/build_battle/process_end

