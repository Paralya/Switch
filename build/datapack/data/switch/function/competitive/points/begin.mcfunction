
#> switch:competitive/points/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/start
#

scoreboard players add #game switch.competitive 1
scoreboard players set #captured switch.competitive 0
function switch:competitive/clock
data modify storage switch:competitive played_factor set from storage switch:competitive factor

# The modes expect their players in the dimension of the games
execute in switch:game run tp @a[tag=!detached] 0 69 0

scoreboard players operation @a[tag=!detached] switch.competitive.game = #game switch.competitive
scoreboard players set @a[tag=!detached] switch.competitive.out 0
execute as @a[tag=!detached] run scoreboard players operation @s switch.competitive.kills = @s switch.stats.kills

