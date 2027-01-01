
#> switch:competitive/auction/sale/sold/step_10
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

data merge entity @e[tag=switch.auction.hammer,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.76f,0.95f,0f],left_rotation:[0f,0f,0.3827f,0.9239f],right_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f]}}
scoreboard players add #auction_sold_step switch.data 1

