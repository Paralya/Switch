
#> switch:competitive/auction/sale/unsold/step_8
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -29.003 104.472 -1996.795
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -30.205 104.472 -1997.997
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -30.505 104.472 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -30.205 104.472 -2001.003
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -29.003 104.472 -2002.205
scoreboard players add #auction_unsold_step switch.data 1

