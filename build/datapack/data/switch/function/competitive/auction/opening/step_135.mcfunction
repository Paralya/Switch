
#> switch:competitive/auction/opening/step_135
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.18f,0.18f,10.4605f]}}
execute if score #lot switch.competitive matches 1 run data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.18f,0.18f,10.4605f]}}
execute if score #lot switch.competitive matches 2 run data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.18f,0.18f,10.1697f]}}
execute if score #lot switch.competitive matches 3 run data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.18f,0.18f,10.4605f]}}
execute if score #lot switch.competitive matches 4 run data merge entity @e[tag=switch.auction.ray,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.18f,0.18f,10.4605f]}}
scoreboard players add #auction_opening_step switch.data 1

