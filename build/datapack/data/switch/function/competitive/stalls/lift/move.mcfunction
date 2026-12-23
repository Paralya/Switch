
#> switch:competitive/stalls/lift/move
#
# @within	switch:competitive/stalls/lift/main {key:point,height:0.02,level:3}
#			switch:competitive/stalls/lift/main {key:point,height:0.05,level:2}
#			switch:competitive/stalls/lift/main {key:point,height:0.09,level:1}
#			switch:competitive/stalls/lift/main {key:point,height:-0.09,level:0}
#			switch:competitive/stalls/lift/main {key:point,height:-0.05,level:1}
#			switch:competitive/stalls/lift/main {key:point,height:-0.02,level:2}
#			switch:competitive/stalls/lift/main {key:objects,height:0.02,level:3}
#			switch:competitive/stalls/lift/main {key:objects,height:0.05,level:2}
#			switch:competitive/stalls/lift/main {key:objects,height:0.09,level:1}
#			switch:competitive/stalls/lift/main {key:objects,height:-0.09,level:0}
#			switch:competitive/stalls/lift/main {key:objects,height:-0.05,level:1}
#			switch:competitive/stalls/lift/main {key:objects,height:-0.02,level:2}
#
# @args		key (unknown)
#			level (int)
#			height (double)
#

$scoreboard players set #lift_$(key) switch.competitive $(level)
$execute as @e[tag=switch.competitive.stall.lift.$(key)] at @s run tp @s ~ ~$(height) ~

