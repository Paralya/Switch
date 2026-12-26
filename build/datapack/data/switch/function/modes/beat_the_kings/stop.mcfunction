
#> switch:modes/beat_the_kings/stop
#
# @within	switch:modes/beat_the_kings/calls/stop
#

function switch:modes/_common/recap/stop
team remove switch.temp.civil
team remove switch.temp.king

scoreboard objectives remove switch.temp.cooldown
scoreboard objectives remove switch.temp.killed_kings

