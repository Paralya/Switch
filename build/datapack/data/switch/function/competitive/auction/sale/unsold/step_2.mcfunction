
#> switch:competitive/auction/sale/unsold/step_2
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -27.616 102.384 -1999.290
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -27.710 102.384 -1999.384
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -27.733 102.384 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -27.710 102.384 -1999.616
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -27.616 102.384 -1999.710
scoreboard players add #auction_unsold_step switch.data 1

