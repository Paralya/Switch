
#> switch:competitive/stalls/add_hitbox
#
# @executed	positioned 21.500 102.000 -2007.970
#
# @within	switch:competitive/stalls/build {trigger:31} [ positioned 21.500 102.000 -2007.970 ]
#			switch:competitive/stalls/build {trigger:33} [ positioned 29.500 102.000 -2007.970 ]
#			switch:competitive/stalls/build {trigger:34} [ positioned 37.500 102.000 -2007.970 ]
#			switch:competitive/stalls/build {trigger:37} [ positioned 45.500 102.000 -2007.970 ]
#			switch:competitive/stalls/build {trigger:32} [ positioned 21.500 102.000 -1991.030 ]
#			switch:competitive/stalls/build {trigger:35} [ positioned 29.500 102.000 -1991.030 ]
#			switch:competitive/stalls/build {trigger:36} [ positioned 37.500 102.000 -1991.030 ]
#			switch:competitive/stalls/build {trigger:39} [ positioned 45.500 102.000 -1991.030 ]
#
# @args		trigger (int)
#

data merge entity @s {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.hitbox"],width:5.7f,height:3.6f,response:1b}
$function #bs.interaction:on_right_click {run:"function switch:competitive/stalls/click {trigger:$(trigger)}",executor:"source"}
$function #bs.interaction:on_left_click {run:"function switch:competitive/stalls/click {trigger:$(trigger)}",executor:"source"}
$function #bs.interaction:on_hover_enter {run:"function switch:competitive/stalls/look {trigger:$(trigger)}",executor:"source"}
$function #bs.interaction:on_hover_leave {run:"function switch:competitive/stalls/look_away {trigger:$(trigger)}",executor:"source"}

