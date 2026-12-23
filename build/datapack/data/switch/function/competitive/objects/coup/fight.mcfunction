
#> switch:competitive/objects/coup/fight
#
# @within	switch:competitive/objects/coup/step_7
#

execute unless entity @a[tag=switch.coupdetat,tag=!detached] run return run function switch:competitive/intermission
execute as @a[tag=switch.coupdetat,tag=!detached,limit=1] in switch:game run function switch:modes/_coupdetat/_force_start
execute in switch:game run gamerule minecraft:send_command_feedback false
time of switch:game set 6000

