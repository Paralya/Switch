
#> switch:prestige/ceremony/viewer/keep_seat
#
# @executed	as @a[tag=switch.prestige.viewer] & at @s
#
# @within	switch:prestige/ceremony/viewer/seat with storage switch:prestige seat
#
# @args		id (unknown)
#

$data modify storage switch:prestige seats.i$(id) set from storage switch:prestige seat

