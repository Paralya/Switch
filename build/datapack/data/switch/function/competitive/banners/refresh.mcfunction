
#> switch:competitive/banners/refresh
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/group/remove_by_host
#			switch:competitive/banners/leave
#			switch:competitive/banners/enter
#			switch:competitive/request/welcome
#			switch:competitive/launch
#

execute unless score #state switch.competitive matches 1 run return 0
function switch:competitive/banners/update
execute as @a[tag=!detached] run function switch:competitive/banners/draw

