
#> switch:competitive/launch
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 1 run return fail
function switch:competitive/group/trim
function switch:competitive/banners/refresh
data modify storage switch:competitive temp.names set value []
execute if score #size switch.competitive matches 2.. as @a[tag=!detached] unless score @s switch.competitive.group matches 1.. run function switch:competitive/group/name_undecided
execute if data storage switch:competitive temp.names[0] run return run function switch:competitive/dialog/launch/main
function switch:competitive/force_launch

