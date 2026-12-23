
#> switch:competitive/auction/sale/sold/step_2
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

data merge entity @e[tag=switch.auction.hammer,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[2.6f,2.4f,0f],left_rotation:[0f,0f,0.3007f,0.9537f],right_rotation:[0f,0f,0f,1f],scale:[2.6157f,2.6157f,2.6157f]}}
scoreboard players add #auction_sold_step switch.data 1

