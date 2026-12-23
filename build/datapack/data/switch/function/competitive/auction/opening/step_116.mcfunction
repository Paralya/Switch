
#> switch:competitive/auction/opening/step_116
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -30.776 104.818 -1993.603
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -33.397 104.818 -1996.224
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -33.997 104.818 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -33.397 104.818 -2002.776
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -30.776 104.818 -2005.397
scoreboard players add #auction_opening_step switch.data 1

