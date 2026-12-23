
#> switch:competitive/auction/sale/raise_hammer
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/step_0
#

kill @e[tag=switch.auction.sign]
summon item_display -27.5 101 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.hammer"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,item:{id:"minecraft:mace"},item_display:"gui",transformation:{translation:[2.6f,2.4f,0f],left_rotation:[0f,0f,0.3007f,0.9537f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}

