
#> switch:competitive/auction/sale/unsold/step_23
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

kill @e[tag=switch.auction.prize]
execute if score #lot switch.competitive matches 0 run particle dust{color:16049080,scale:1.6} -32.5 104 -1990.5 0.5 0.8 0.5 0 40 force
execute if score #lot switch.competitive matches 1 run particle dust{color:9236540,scale:1.6} -36.5 104 -1994.5 0.5 0.8 0.5 0 40 force
execute if score #lot switch.competitive matches 2 run particle dust{color:11889663,scale:1.6} -37.5 104 -1999.5 0.5 0.8 0.5 0 40 force
execute if score #lot switch.competitive matches 3 run particle dust{color:16769098,scale:1.6} -36.5 104 -2004.5 0.5 0.8 0.5 0 40 force
execute if score #lot switch.competitive matches 4 run particle dust{color:16731486,scale:1.6} -32.5 104 -2008.5 0.5 0.8 0.5 0 40 force
execute as @a[tag=!detached] at @s run playsound block.vault.close_shutter ambient @s ~ ~ ~ 0.9 0.8
scoreboard players add #auction_unsold_step switch.data 1

