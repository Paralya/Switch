
#> switch:player/jump_timer/stopwatch_remove
#
# @executed	as @a[tag=switch.prestige.viewer] & at @s
#
# @within	switch:player/jump_timer/cancel with storage switch:temp jt_sw
#
# @args		pid (unknown)
#

$stopwatch remove switch:jump_timer/$(pid)

