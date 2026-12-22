
#> switch:competitive/group/move
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/banners/enter
#			switch:competitive/request/welcome
#

scoreboard players reset @s switch.competitive.ask
scoreboard players reset @s switch.competitive.ask_ticks
execute if score @s switch.competitive.group matches 1.. run function switch:competitive/group/leave_by_choice
function switch:competitive/group/join

