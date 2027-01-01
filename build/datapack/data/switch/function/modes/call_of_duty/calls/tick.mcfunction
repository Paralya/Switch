
#> switch:modes/call_of_duty/calls/tick
#
# @within	switch:engine/signals/macro_tick
#

execute if data storage switch:main {current_game:"call_of_duty"} run function switch:modes/call_of_duty/tick

