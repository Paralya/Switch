
#> switch:competitive/auction/sale/unsold/step_6
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -28.413 103.741 -1997.857
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -29.143 103.741 -1998.587
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -29.326 103.741 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -29.143 103.741 -2000.413
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -28.413 103.741 -2001.143
scoreboard players add #auction_unsold_step switch.data 1

