
#> switch:modes/murder_mystery/stop
#
# @within	switch:modes/murder_mystery/calls/stop
#

function switch:modes/_common/recap/stop
team remove switch.temp.murder_mystery
scoreboard objectives remove switch.temp.role
scoreboard objectives remove switch.temp.nb_arrows_get
scoreboard objectives remove switch.temp.throw_reload

