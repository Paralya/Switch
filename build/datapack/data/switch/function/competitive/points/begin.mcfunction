
#> switch:competitive/points/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/start
#

scoreboard players add #game switch.competitive 1
scoreboard players set #captured switch.competitive 0
function switch:competitive/history/open_game with storage switch:competitive
function switch:competitive/clock
data modify storage switch:competitive played_factor set from storage switch:competitive factor

# The games start from the hour and the rules they know, not from those of the palace
execute in switch:game run function switch:utils/reset_gamerules
execute in switch:game run gamerule minecraft:send_command_feedback false
function switch:utils/set_dynamic_time

scoreboard players operation @a[tag=!detached] switch.competitive.game = #game switch.competitive
scoreboard players set @a[tag=!detached] switch.competitive.out 0
execute as @a[tag=!detached] run scoreboard players operation @s switch.competitive.kills = @s switch.stats.kills

