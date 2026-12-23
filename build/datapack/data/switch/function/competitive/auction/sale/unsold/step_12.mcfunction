
#> switch:competitive/auction/sale/unsold/step_12
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -30.340 105.262 -1994.388
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -32.612 105.262 -1996.660
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -33.180 105.262 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -32.612 105.262 -2002.340
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -30.340 105.262 -2004.612
scoreboard players add #auction_unsold_step switch.data 1

