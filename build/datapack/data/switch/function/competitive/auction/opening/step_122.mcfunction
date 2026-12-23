
#> switch:competitive/auction/opening/step_122
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -29.441 105.175 -1996.005
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -30.994 105.175 -1997.559
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -31.350 105.175 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -30.994 105.175 -2001.441
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -29.441 105.175 -2002.995
scoreboard players add #auction_opening_step switch.data 1

