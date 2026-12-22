
#> switch:competitive/group/count_mine
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/group/draw_if_alone
#			switch:competitive/group/find_lone
#			switch:competitive/group/join_lone
#			switch:competitive/dialog/players/count_others
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
function switch:competitive/group/count

