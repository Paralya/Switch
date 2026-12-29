
#> switch:border/scale
#
# @within	switch:border/raise with storage switch:border zone
#			switch:border/advance with storage switch:border zone
#
# @args		width (unknown)
#

$execute as @e[type=item_display,tag=switch.border] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{scale:[$(width)f,192f,$(width)f]}}

