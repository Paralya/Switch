
#> switch:competitive/auction/sale/unsold/step_16
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -31.587 104.916 -1992.143
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -34.857 104.916 -1995.413
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -35.674 104.916 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -34.857 104.916 -2003.587
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -31.587 104.916 -2006.857
scoreboard players add #auction_unsold_step switch.data 1

