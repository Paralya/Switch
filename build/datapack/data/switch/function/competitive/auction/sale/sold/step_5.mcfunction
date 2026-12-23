
#> switch:competitive/auction/sale/sold/step_5
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

data merge entity @e[tag=switch.auction.prize,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,1.2656f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players add #auction_sold_step switch.data 1

