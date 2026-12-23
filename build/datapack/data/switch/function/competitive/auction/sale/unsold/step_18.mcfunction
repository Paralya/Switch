
#> switch:competitive/auction/sale/unsold/step_18
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -32.064 104.507 -1991.284
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -35.716 104.507 -1994.936
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -36.628 104.507 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -35.716 104.507 -2004.064
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -32.064 104.507 -2007.716
scoreboard players add #auction_unsold_step switch.data 1

