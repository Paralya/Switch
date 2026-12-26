
#> switch:modes/infected/death/zombie_upgrades
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/infected/death/zombie_give
#			switch:shop/infected
#

execute if score @s switch.infected.zombie_speed matches 0 run attribute @s movement_speed base set 0.115
execute if score @s switch.infected.zombie_speed matches 1 run attribute @s movement_speed base set 0.116
execute if score @s switch.infected.zombie_speed matches 2 run attribute @s movement_speed base set 0.117
execute if score @s switch.infected.zombie_speed matches 3 run attribute @s movement_speed base set 0.118
execute if score @s switch.infected.zombie_speed matches 4 run attribute @s movement_speed base set 0.119
execute if score @s switch.infected.zombie_speed matches 5 run attribute @s movement_speed base set 0.120
execute if score @s switch.infected.zombie_speed matches 6 run attribute @s movement_speed base set 0.121
execute if score @s switch.infected.zombie_speed matches 7 run attribute @s movement_speed base set 0.122
execute if score @s switch.infected.zombie_speed matches 8 run attribute @s movement_speed base set 0.123
execute if score @s switch.infected.zombie_speed matches 9 run attribute @s movement_speed base set 0.124
execute if score @s switch.infected.zombie_speed matches 10 run attribute @s movement_speed base set 0.125
effect clear @s jump_boost
execute if score @s switch.infected.zombie_jump matches 0 run effect give @s jump_boost infinite 0 true
execute if score @s switch.infected.zombie_jump matches 1 run effect give @s jump_boost infinite 1 true

