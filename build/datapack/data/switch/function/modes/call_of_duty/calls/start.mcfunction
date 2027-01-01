
#> switch:modes/call_of_duty/calls/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/macro_start
#

execute if data storage switch:main {current_game:"call_of_duty"} run function switch:modes/call_of_duty/start

