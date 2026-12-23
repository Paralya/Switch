
#> switch:competitive/auction/bids/calm
#
# @within	switch:competitive/auction/bids/tick
#

scoreboard players remove #pulse switch.competitive 1
execute if score #pulse switch.competitive matches 0 run data merge entity @e[tag=switch.auction.price,limit=1] {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0f,0f],scale:[2.1f,2.1f,2.1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

