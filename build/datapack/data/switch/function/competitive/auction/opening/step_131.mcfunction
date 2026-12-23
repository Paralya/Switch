
#> switch:competitive/auction/opening/step_131
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -27.667 102.575 -1999.200
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -27.800 102.575 -1999.333
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -27.831 102.575 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -27.800 102.575 -1999.667
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -27.667 102.575 -1999.800
scoreboard players add #auction_opening_step switch.data 1

