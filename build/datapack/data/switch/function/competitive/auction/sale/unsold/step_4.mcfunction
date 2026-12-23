
#> switch:competitive/auction/sale/unsold/step_4
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -27.936 102.980 -1998.716
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -28.284 102.980 -1999.064
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -28.372 102.980 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -28.284 102.980 -1999.936
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -27.936 102.980 -2000.284
scoreboard players add #auction_unsold_step switch.data 1

