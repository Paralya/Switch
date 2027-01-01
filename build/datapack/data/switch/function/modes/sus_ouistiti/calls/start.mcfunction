
#> switch:modes/sus_ouistiti/calls/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/macro_start
#

execute if data storage switch:main {current_game:"sus_ouistiti"} run function switch:modes/sus_ouistiti/start

