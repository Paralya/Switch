
#> switch:modes/tnt_run/second
#
# @within	switch:modes/tnt_run/calls/second
#

# Classic timer
scoreboard players add #tnt_run_seconds switch.data 1
function switch:modes/tnt_run/xp_bar

# Start countdown
execute if score #tnt_run_seconds switch.data matches -5..-1 run function switch:sounds/countdown/second
execute if score #tnt_run_seconds switch.data matches 0 run function switch:sounds/countdown/go
function switch:modes/tnt_run/translations/second

