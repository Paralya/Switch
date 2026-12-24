
#> switch:competitive/group/join_lone
#
# @executed	as @a[tag=switch.competitive.drawn]
#
# @within	switch:competitive/group/complete [ as @a[tag=switch.competitive.drawn] ]
#

execute unless score #lone switch.competitive matches 1.. run return 0
function switch:competitive/group/count_mine
execute unless score #members switch.competitive matches 3.. run return fail
function switch:competitive/group/leave
scoreboard players operation #group switch.competitive = #lone switch.competitive
scoreboard players set #lone switch.competitive 0
function switch:competitive/group/join

