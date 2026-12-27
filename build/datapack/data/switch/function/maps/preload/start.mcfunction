
#> switch:maps/preload/start
#
# @within	switch:maps/preload/main with storage switch:temp preload
#
# @args		map (unknown)
#

$execute unless score #rg_$(map) switch.data matches 0.. run function switch:maps/survival/$(map)/preload

