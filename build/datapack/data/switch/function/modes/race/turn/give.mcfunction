
#> switch:modes/race/turn/give
#
# @executed	as @a[tag=!...,scores={switch.alive=1}]
#
# @within	switch:modes/race/turn/tick [ as @a[tag=!...,scores={switch.alive=1}] ]
#			switch:modes/race/checkpoints/player_in
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.checkpoint = @s switch.checkpoint
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.lap = @s switch.lap
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.temp.checkpoint = @s switch.temp.checkpoint
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.temp.pos_on_last_lap = @s switch.temp.pos_on_last_lap
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.temp.pv_classement = @s switch.temp.pv_classement
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.temp.id = @s switch.temp.id
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.respawn_cp_id = @s switch.respawn_cp_id
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.hard_respawn_cp_id = @s switch.hard_respawn_cp_id
execute unless function switch:competitive/squads/turns/pass run return 0

execute on vehicle run tag @s add switch.given
execute if score #map_type switch.data matches 0 if predicate shopping_kart:input/forward as @e[tag=switch.given] run function switch:modes/race/turn/roll_on
ride @s dismount
clear @s
scoreboard players reset @s switch.alive
scoreboard players operation @a[tag=switch.next_turn] switch.temp.sidebar = @s switch.temp.sidebar
scoreboard players reset @s switch.temp.sidebar
execute if score #map_type switch.data matches 1 as @e[tag=switch.given] run function switch:modes/race/turn/keep_speed
execute at @s as @a[tag=switch.next_turn] run function switch:modes/race/turn/take
execute as @e[tag=switch.given] run tag @s remove switch.given
function switch:competitive/squads/turns/watch

