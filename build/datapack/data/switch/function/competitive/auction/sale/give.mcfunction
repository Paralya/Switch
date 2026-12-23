
#> switch:competitive/auction/sale/give
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/step_21
#

data merge entity @e[tag=switch.auction.prize,limit=1] {teleport_duration:14,start_interpolation:0,interpolation_duration:14,transformation:{translation:[0f,0f,0f],scale:[0.4f,0.4f,0.4f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @a[tag=switch.auction.leader,tag=!detached,limit=1] run tp @e[tag=switch.auction.prize,limit=1] ~ ~1.1 ~

