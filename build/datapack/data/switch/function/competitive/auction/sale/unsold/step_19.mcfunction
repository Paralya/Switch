
#> switch:competitive/auction/sale/unsold/step_19
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

data merge entity @e[tag=switch.auction.prize,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[1.0116f,1.0116f,1.0116f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players add #auction_unsold_step switch.data 1

