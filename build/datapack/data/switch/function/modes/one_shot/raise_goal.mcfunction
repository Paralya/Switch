
#> switch:modes/one_shot/raise_goal
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/one_shot/start
#

scoreboard players set #factor switch.data 6
scoreboard players operation #goal switch.data = #size switch.competitive
scoreboard players operation #goal switch.data *= #factor switch.data
scoreboard players add #goal switch.data 12

