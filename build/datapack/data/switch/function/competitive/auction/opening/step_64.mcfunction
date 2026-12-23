
#> switch:competitive/auction/opening/step_64
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

data merge entity @e[tag=switch.auction.lot_3,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[2.1754f,2.1754f,2.1754f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players add #auction_opening_step switch.data 1

