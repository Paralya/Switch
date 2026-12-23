
#> switch:competitive/auction/opening/step_128
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -28.107 103.546 -1998.408
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -28.592 103.546 -1998.893
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -28.703 103.546 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -28.592 103.546 -2000.107
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -28.107 103.546 -2000.592
scoreboard players add #auction_opening_step switch.data 1

