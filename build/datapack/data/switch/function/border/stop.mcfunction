
#> switch:border/stop
#
# @within	switch:engine/stop
#

scoreboard players set #border switch.data 0
execute at @e[type=item_display,tag=switch.border] run forceload remove ~ ~
kill @e[tag=switch.border]

