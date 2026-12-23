
#> switch:competitive/stalls/clear
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/close
#			switch:competitive/stalls/build
#

kill @e[tag=switch.competitive.stall]
execute as @a[tag=switch.competitive.in_shop] run function switch:competitive/stalls/leave

