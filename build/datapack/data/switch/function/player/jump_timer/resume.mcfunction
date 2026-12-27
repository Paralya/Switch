
#> switch:player/jump_timer/resume
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/ceremony/viewer/return
#

scoreboard players operation #paused_at switch.data = @s switch.jump_timer
function switch:player/jump_timer/query
scoreboard players operation @s switch.jump_timer_paused += @s switch.jump_timer
scoreboard players operation @s switch.jump_timer_paused -= #paused_at switch.data

