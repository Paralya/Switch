
#> switch:competitive/config/reset_pool
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/toggle_map with storage switch:competitive temp.entry.maps[0]
#
# @args		pool (unknown)
#

$data remove storage switch:competitive config.banned.$(pool)

