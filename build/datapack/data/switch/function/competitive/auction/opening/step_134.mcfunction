
#> switch:competitive/auction/opening/step_134
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -27.500 102.150 -1999.500
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -27.500 102.150 -1999.500
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -27.500 102.150 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -27.500 102.150 -1999.500
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -27.500 102.150 -1999.500
scoreboard players add #auction_opening_step switch.data 1

