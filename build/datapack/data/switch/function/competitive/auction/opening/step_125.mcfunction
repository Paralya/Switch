
#> switch:competitive/auction/opening/step_125
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run tp @e[tag=switch.auction.prize,limit=1] -28.729 104.552 -1997.289
execute if score #lot switch.competitive matches 1 run tp @e[tag=switch.auction.prize,limit=1] -29.711 104.552 -1998.271
execute if score #lot switch.competitive matches 2 run tp @e[tag=switch.auction.prize,limit=1] -29.936 104.552 -1999.500
execute if score #lot switch.competitive matches 3 run tp @e[tag=switch.auction.prize,limit=1] -29.711 104.552 -2000.729
execute if score #lot switch.competitive matches 4 run tp @e[tag=switch.auction.prize,limit=1] -28.729 104.552 -2001.711
scoreboard players add #auction_opening_step switch.data 1

