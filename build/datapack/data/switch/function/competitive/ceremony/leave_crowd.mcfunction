
#> switch:competitive/ceremony/leave_crowd
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/ceremony/start with storage switch:competitive podium[0]
#			switch:competitive/ceremony/start with storage switch:competitive podium[1]
#			switch:competitive/ceremony/start with storage switch:competitive podium[2]
#
# @args		group (unknown)
#

$data remove storage switch:competitive crowd[{group:$(group)}]

