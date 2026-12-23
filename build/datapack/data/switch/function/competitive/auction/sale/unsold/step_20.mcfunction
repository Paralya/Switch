
#> switch:competitive/auction/sale/unsold/step_20
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -32.384 104.148 -1990.710
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -36.290 104.148 -1994.616
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -37.267 104.148 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -36.290 104.148 -2004.384
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -32.384 104.148 -2008.290
scoreboard players add #auction_unsold_step switch.data 1

