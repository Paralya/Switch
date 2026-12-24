
#> switch:modes/race/turn/keep_speed
#
# @executed	as @e[tag=switch.given]
#
# @within	switch:modes/race/turn/give [ as @e[tag=switch.given] ]
#

scoreboard players operation @a[tag=switch.next_turn] switch.competitive.boat_given_x = @s switch.competitive.boat_speed_x
scoreboard players operation @a[tag=switch.next_turn] switch.competitive.boat_given_z = @s switch.competitive.boat_speed_z

