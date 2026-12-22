
#> switch:prestige/ceremony/viewer/take_seat
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/ceremony/viewer/return with storage switch:prestige seat
#
# @args		id (unknown)
#

$data modify storage switch:prestige seat set from storage switch:prestige seats.i$(id)
$data remove storage switch:prestige seats.i$(id)

