
#> switch:competitive/points/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/start
#

# A race whose players vote for another map starts again before its end: it is the same game
execute if score #captured switch.competitive matches 1 run function switch:competitive/points/open_game
scoreboard players set #captured switch.competitive 0
scoreboard players set #dealt switch.competitive 0
function switch:competitive/clock
data modify storage switch:competitive played_factor set from storage switch:competitive factor

# The games start from the hour and the rules they know, not from those of the palace
execute in switch:game run function switch:utils/reset_gamerules
execute in switch:game run gamerule minecraft:send_command_feedback false
function switch:utils/set_dynamic_time

scoreboard players operation @a[tag=!detached] switch.competitive.game = #game switch.competitive
scoreboard players set @a[tag=!detached] switch.competitive.out 0
execute as @a[tag=!detached] run scoreboard players operation @s switch.competitive.kills = @s switch.stats.kills
function switch:competitive/squads/begin

