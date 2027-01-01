
#> switch:modes/call_of_duty/calls/stop
#
# @within	switch:engine/signals/macro_stop
#

execute if data storage switch:main {current_game:"call_of_duty"} run function switch:modes/call_of_duty/stop

