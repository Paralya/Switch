
#> switch:competitive/auction/opening/step_141
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

data merge entity @e[tag=switch.auction.prize,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[1.6296f,1.6296f,1.6296f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players add #auction_opening_step switch.data 1

