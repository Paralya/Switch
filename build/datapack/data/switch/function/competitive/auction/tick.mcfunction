
#> switch:competitive/auction/tick
#
# @within	switch:competitive/tick
#

scoreboard players add #beat switch.competitive 1
scoreboard players operation #beat switch.competitive %= #36 switch.data
execute if score #beat switch.competitive matches 0 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,0.0779f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #beat switch.competitive matches 6 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,0.0779f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #beat switch.competitive matches 12 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #beat switch.competitive matches 18 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.0779f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #beat switch.competitive matches 24 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.0779f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #beat switch.competitive matches 30 run data merge entity @e[tag=switch.auction.hovering,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

execute if score #auction switch.competitive matches 1 run return run function switch:competitive/auction/opening/main
execute in switch:game run function switch:competitive/auction/gems/tick
execute if score #auction switch.competitive matches 2 run return run function switch:competitive/auction/bids/tick
execute if score #auction_sold_active switch.data matches 1 in switch:game run function switch:competitive/auction/sale/sold/tick
execute if score #auction_unsold_active switch.data matches 1 in switch:game run function switch:competitive/auction/sale/unsold/tick

