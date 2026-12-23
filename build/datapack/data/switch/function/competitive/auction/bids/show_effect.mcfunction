
#> switch:competitive/auction/bids/show_effect
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/bids/open
#			switch:competitive/auction/bids/accept
#

scoreboard players set #called switch.competitive 0
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[tag=switch.auction.effect,limit=1] text set from storage switch:competitive auction.object.effect_fr
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[tag=switch.auction.effect,limit=1] text set from storage switch:competitive auction.object.effect_en
data merge entity @e[tag=switch.auction.effect,limit=1] {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0f,0f],scale:[1.25f,1.25f,1.25f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

