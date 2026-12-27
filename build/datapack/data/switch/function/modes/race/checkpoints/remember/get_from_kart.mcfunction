
#> switch:modes/race/checkpoints/remember/get_from_kart
#
# @executed	as @e[tag=switch.vehicle,predicate=switch:have_temp_player_passenger]
#
# @within	switch:modes/race/checkpoints/remember/main [ as @e[tag=switch.vehicle,predicate=switch:have_temp_player_passenger] ]
#

function switch:modes/race/tm_blocks/reset_checkpoint

data modify storage switch:main kart set from entity @s
data modify storage switch:main temp.Pos set from storage switch:main kart.Pos
data modify storage switch:main temp.Rotation set from storage switch:main kart.Rotation
data modify storage switch:main temp.Motion set from storage switch:main kart.Motion
data modify storage switch:main temp.Tags set from storage switch:main kart.Tags
data modify storage switch:main temp.active_effects set from storage switch:main kart.active_effects
data modify storage switch:main temp.Fire set from storage switch:main kart.Fire
data modify storage switch:main temp.HurtTime set from storage switch:main kart.HurtTime
data modify storage switch:main temp.Brain set from storage switch:main kart.Brain
execute store result storage switch:main temp.scores.shopping_kart.engine int 1 run scoreboard players get @s shopping_kart.engine
execute store result storage switch:main temp.scores.shopping_kart.max_engine int 1 run scoreboard players get @s shopping_kart.max_engine
execute store result storage switch:main temp.scores.shopping_kart.motion_x int 1 run scoreboard players get @s shopping_kart.motion_x
execute store result storage switch:main temp.scores.shopping_kart.motion_z int 1 run scoreboard players get @s shopping_kart.motion_z
execute store result storage switch:main temp.scores.shopping_kart.predicted_pos_x int 1 run scoreboard players get @s shopping_kart.predicted_pos_x
execute store result storage switch:main temp.scores.shopping_kart.predicted_pos_z int 1 run scoreboard players get @s shopping_kart.predicted_pos_z
execute store result storage switch:main temp.scores.shopping_kart.old_pos_x int 1 run scoreboard players get @s shopping_kart.old_pos_x
execute store result storage switch:main temp.scores.shopping_kart.old_pos_y int 1 run scoreboard players get @s shopping_kart.old_pos_y
execute store result storage switch:main temp.scores.shopping_kart.old_pos_z int 1 run scoreboard players get @s shopping_kart.old_pos_z
execute store result storage switch:main temp.scores.shopping_kart.booster_timer int 1 run scoreboard players get @s shopping_kart.booster_timer
execute store result storage switch:main temp.scores.shopping_kart.reactor_boost int 1 run scoreboard players get @s shopping_kart.reactor_boost
execute store result storage switch:main temp.scores.shopping_kart.cruise_control int 1 run scoreboard players get @s shopping_kart.cruise_control
execute store result storage switch:main temp.scores.shopping_kart.heading int 1 run scoreboard players get @s shopping_kart.heading

