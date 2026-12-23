
#> switch:competitive/auction/sale/unsold/step_14
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -30.997 105.210 -1993.205
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -33.795 105.210 -1996.003
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -34.495 105.210 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -33.795 105.210 -2002.997
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -30.997 105.210 -2005.795
scoreboard players add #auction_unsold_step switch.data 1

