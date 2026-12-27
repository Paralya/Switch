
#> switch:player/jump_timer/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/jump_timer/tick {id:1}
#			switch:player/jump_timer/tick {id:2}
#			switch:player/jump_timer/tick {id:3}
#			switch:player/jump_timer/tick {id:4}
#			switch:player/jump_timer/tick {id:5}
#			switch:player/jump_timer/tick {id:6}
#			switch:player/jump_timer/tick {id:7}
#			switch:player/jump_timer/tick {id:8}
#			switch:player/jump_timer/tick {id:9}
#			switch:player/jump_timer/tick {id:10}
#			switch:player/jump_timer/tick {id:11}
#			switch:player/jump_timer/tick {id:12}
#			switch:player/jump_timer/tick {id:13}
#
# @args		id (int)
#

$scoreboard players set @s switch.jump_timer_id $(id)
scoreboard players set @s switch.jump_timer 0
scoreboard players set @s switch.jump_timer_paused 0
tag @s add switch.jump_timing
execute store result storage switch:temp jt_sw.pid int 1 run scoreboard players get @s switch.id
function switch:player/jump_timer/stopwatch_start with storage switch:temp jt_sw

# A checkpoint placed before this start could skip part of the jump
execute if entity @s[tag=switch.practice] run function switch:player/practice/clear_checkpoints

