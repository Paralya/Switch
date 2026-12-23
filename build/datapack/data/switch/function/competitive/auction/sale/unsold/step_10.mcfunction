
#> switch:competitive/auction/sale/unsold/step_10
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -29.660 105.010 -1995.612
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -31.388 105.010 -1997.340
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -31.820 105.010 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -31.388 105.010 -2001.660
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -29.660 105.010 -2003.388
scoreboard players add #auction_unsold_step switch.data 1

