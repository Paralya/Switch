
#> switch:competitive/config/read_entry
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/toggle_game with storage switch:competitive temp
#			switch:competitive/config/show_maps with storage switch:competitive temp
#			switch:competitive/config/toggle_map with storage switch:competitive temp
#			switch:competitive/objects/coup/choose with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data modify storage switch:competitive temp.entry set from storage switch:competitive entries[$(rank)]

