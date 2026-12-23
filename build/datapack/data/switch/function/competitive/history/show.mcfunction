
#> switch:competitive/history/show
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if score #state switch.competitive matches 1..2 run return fail
execute unless data storage switch:competitive recap run return fail
title @s clear
execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set from storage switch:competitive recap.fr
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set from storage switch:competitive recap.en
function switch:competitive/dialog/send with storage switch:competitive

