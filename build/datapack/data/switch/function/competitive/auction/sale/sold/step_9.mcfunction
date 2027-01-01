
#> switch:competitive/auction/sale/sold/step_9
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

data merge entity @e[tag=switch.auction.hammer,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[2.14f,2.0375f,0f],left_rotation:[0f,0f,-0.2588f,0.9659f],right_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f]}}
scoreboard players add #auction_sold_step switch.data 1

