
#> switch:competitive/auction/opening/step_112
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -31.216 104.266 -1992.811
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -34.189 104.266 -1995.784
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -34.869 104.266 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -34.189 104.266 -2003.216
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -31.216 104.266 -2006.189
scoreboard players add #auction_opening_step switch.data 1

