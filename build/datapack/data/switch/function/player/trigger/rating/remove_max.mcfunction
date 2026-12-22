
#> switch:player/trigger/rating/remove_max
#
# @within	switch:player/trigger/rating/sort_loop with storage switch:main max
#
# @args		index (unknown)
#

$data remove storage switch:ratings all[{index:$(index)}]

