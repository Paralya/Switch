
#> switch:player/trigger/succes/mode_ids
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry with storage switch:main
#
# @args		current_game (unknown)
#

$data modify storage switch:temp ids set from storage switch:advancements by_mode.$(current_game)

