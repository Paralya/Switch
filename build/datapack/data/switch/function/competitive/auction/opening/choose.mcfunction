
#> switch:competitive/auction/opening/choose
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_109
#

execute if score #lit switch.competitive matches 0 run tag @e[tag=switch.auction.lot_0] add switch.auction.prize
execute if score #lit switch.competitive matches 1 run tag @e[tag=switch.auction.lot_1] add switch.auction.prize
execute if score #lit switch.competitive matches 2 run tag @e[tag=switch.auction.lot_2] add switch.auction.prize
execute if score #lit switch.competitive matches 3 run tag @e[tag=switch.auction.lot_3] add switch.auction.prize
execute if score #lit switch.competitive matches 4 run tag @e[tag=switch.auction.lot_4] add switch.auction.prize
execute as @e[tag=switch.auction.lot,tag=!switch.auction.prize] at @s run particle poof ~ ~ ~ 0.2 0.3 0.2 0.02 8 force
kill @e[tag=switch.auction.lot,tag=!switch.auction.prize]
kill @e[tag=switch.auction.label]

