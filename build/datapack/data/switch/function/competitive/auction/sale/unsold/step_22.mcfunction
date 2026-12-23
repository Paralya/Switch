
#> switch:competitive/auction/sale/unsold/step_22
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -32.500 104.000 -1990.500
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -36.500 104.000 -1994.500
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -37.500 104.000 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -36.500 104.000 -2004.500
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -32.500 104.000 -2008.500
scoreboard players add #auction_unsold_step switch.data 1

