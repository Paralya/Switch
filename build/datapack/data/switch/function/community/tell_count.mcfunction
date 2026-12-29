
#> switch:community/tell_count
#
# @executed	as @a[scores={switch.lang=0..}] & at @s
#
# @within	switch:community/tell with storage switch:community
#
# @args		count (unknown)
#

$data modify storage switch:community what set value {fr:"a atteint $(count) objectifs",en:"reached $(count) goals"}

