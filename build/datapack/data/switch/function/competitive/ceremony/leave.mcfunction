
#> switch:competitive/ceremony/leave
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:player/trigger/detach/basic_stuff
#			switch:competitive/arrive
#			switch:competitive/ceremony/clean [ as @a[tag=switch.competitive.viewer] ]
#

tag @s remove switch.competitive.viewer
attribute @s waypoint_receive_range base reset
execute if entity @s[gamemode=spectator] run spectate
gamemode adventure @s[tag=!switch.competitive.spectator]
posteffect remove @s switch:competitive/thaw_1_freeze
posteffect remove @s switch:competitive/thaw_1_opening
posteffect remove @s switch:competitive/thaw_1_show
posteffect remove @s switch:competitive/thaw_2_freeze
posteffect remove @s switch:competitive/thaw_2_opening
posteffect remove @s switch:competitive/thaw_2_show
posteffect remove @s switch:competitive/thaw_3_freeze
posteffect remove @s switch:competitive/thaw_3_opening
posteffect remove @s switch:competitive/thaw_3_show
posteffect remove @s switch:intro/bars

