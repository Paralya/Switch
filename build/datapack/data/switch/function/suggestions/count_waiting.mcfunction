
#> switch:suggestions/count_waiting
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/sign with storage switch:suggestions temp
#
# @args		id (unknown)
#

$execute store result score #waiting switch.data if data storage switch:suggestions list[{id:$(id),done:0b}]

