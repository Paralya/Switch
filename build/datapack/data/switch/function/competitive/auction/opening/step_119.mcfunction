
#> switch:competitive/auction/opening/step_119
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -30.154 105.232 -1994.722
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -32.278 105.232 -1996.846
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -32.764 105.232 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -32.278 105.232 -2002.154
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -30.154 105.232 -2004.278
scoreboard players add #auction_opening_step switch.data 1

