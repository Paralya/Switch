
#> switch:competitive/auction/opening/fade
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_145
#

data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:14}
data modify entity @e[tag=switch.auction.ray,limit=1] transformation.scale[0] set value 0f
data modify entity @e[tag=switch.auction.ray,limit=1] transformation.scale[1] set value 0f
data modify entity @e[tag=switch.auction.ray,limit=1] transformation.translation[0] set value 0f
data modify entity @e[tag=switch.auction.ray,limit=1] transformation.translation[1] set value 0f

