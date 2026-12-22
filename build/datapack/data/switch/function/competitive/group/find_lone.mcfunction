
#> switch:competitive/group/find_lone
#
# @executed	as @a[tag=switch.competitive.drawn]
#
# @within	switch:competitive/group/complete [ as @a[tag=switch.competitive.drawn] ]
#

function switch:competitive/group/count_mine
execute if score #members switch.competitive matches 1 run scoreboard players operation #lone switch.competitive = #group switch.competitive

