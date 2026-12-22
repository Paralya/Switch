
#> switch:maps/survival/operation_pigclaw/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6241.47 -20.23 6413.37 rotated 172.34 2.45 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Operation Pigclaw",subtitle:"TheFRcRaZy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

