
#> switch:player/set_id
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/tick
#			switch:welcome/arrive
#

scoreboard players add #next_id switch.id 1
scoreboard players operation @s switch.id = #next_id switch.id
scoreboard players add #players switch.community 1

# Update player stats
function switch:stats/util_update_player

# Launch tutorial
function switch:player/tutorial/start

