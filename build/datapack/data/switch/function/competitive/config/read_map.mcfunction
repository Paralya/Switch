
#> switch:competitive/config/read_map
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/toggle_map with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data modify storage switch:competitive temp.map set from storage switch:competitive temp.entry.maps[$(rank)]

