
#> switch:competitive/auction/sale/unsold/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/tick [ in switch:game ]
#

scoreboard players add #auction_unsold_ticks switch.data 1
scoreboard players operation #auction_unsold_cs switch.data = #auction_unsold_ticks switch.data
scoreboard players operation #auction_unsold_cs switch.data *= #5 switch.data
execute if score #auction_unsold_step switch.data matches 0 if score #auction_unsold_cs switch.data matches 30.. run function switch:competitive/auction/sale/unsold/step_0
execute if score #auction_unsold_step switch.data matches 1 if score #auction_unsold_cs switch.data matches 30.. run function switch:competitive/auction/sale/unsold/step_1
execute if score #auction_unsold_step switch.data matches 2 if score #auction_unsold_cs switch.data matches 30.. run function switch:competitive/auction/sale/unsold/step_2
execute if score #auction_unsold_step switch.data matches 3 if score #auction_unsold_cs switch.data matches 40.. run function switch:competitive/auction/sale/unsold/step_3
execute if score #auction_unsold_step switch.data matches 4 if score #auction_unsold_cs switch.data matches 40.. run function switch:competitive/auction/sale/unsold/step_4
execute if score #auction_unsold_step switch.data matches 5 if score #auction_unsold_cs switch.data matches 50.. run function switch:competitive/auction/sale/unsold/step_5
execute if score #auction_unsold_step switch.data matches 6 if score #auction_unsold_cs switch.data matches 50.. run function switch:competitive/auction/sale/unsold/step_6
execute if score #auction_unsold_step switch.data matches 7 if score #auction_unsold_cs switch.data matches 60.. run function switch:competitive/auction/sale/unsold/step_7
execute if score #auction_unsold_step switch.data matches 8 if score #auction_unsold_cs switch.data matches 60.. run function switch:competitive/auction/sale/unsold/step_8
execute if score #auction_unsold_step switch.data matches 9 if score #auction_unsold_cs switch.data matches 70.. run function switch:competitive/auction/sale/unsold/step_9
execute if score #auction_unsold_step switch.data matches 10 if score #auction_unsold_cs switch.data matches 70.. run function switch:competitive/auction/sale/unsold/step_10
execute if score #auction_unsold_step switch.data matches 11 if score #auction_unsold_cs switch.data matches 80.. run function switch:competitive/auction/sale/unsold/step_11
execute if score #auction_unsold_step switch.data matches 12 if score #auction_unsold_cs switch.data matches 80.. run function switch:competitive/auction/sale/unsold/step_12
execute if score #auction_unsold_step switch.data matches 13 if score #auction_unsold_cs switch.data matches 90.. run function switch:competitive/auction/sale/unsold/step_13
execute if score #auction_unsold_step switch.data matches 14 if score #auction_unsold_cs switch.data matches 90.. run function switch:competitive/auction/sale/unsold/step_14
execute if score #auction_unsold_step switch.data matches 15 if score #auction_unsold_cs switch.data matches 100.. run function switch:competitive/auction/sale/unsold/step_15
execute if score #auction_unsold_step switch.data matches 16 if score #auction_unsold_cs switch.data matches 100.. run function switch:competitive/auction/sale/unsold/step_16
execute if score #auction_unsold_step switch.data matches 17 if score #auction_unsold_cs switch.data matches 110.. run function switch:competitive/auction/sale/unsold/step_17
execute if score #auction_unsold_step switch.data matches 18 if score #auction_unsold_cs switch.data matches 110.. run function switch:competitive/auction/sale/unsold/step_18
execute if score #auction_unsold_step switch.data matches 19 if score #auction_unsold_cs switch.data matches 120.. run function switch:competitive/auction/sale/unsold/step_19
execute if score #auction_unsold_step switch.data matches 20 if score #auction_unsold_cs switch.data matches 120.. run function switch:competitive/auction/sale/unsold/step_20
execute if score #auction_unsold_step switch.data matches 21 if score #auction_unsold_cs switch.data matches 130.. run function switch:competitive/auction/sale/unsold/step_21
execute if score #auction_unsold_step switch.data matches 22 if score #auction_unsold_cs switch.data matches 130.. run function switch:competitive/auction/sale/unsold/step_22
execute if score #auction_unsold_step switch.data matches 23 if score #auction_unsold_cs switch.data matches 140.. run function switch:competitive/auction/sale/unsold/step_23
execute if score #auction_unsold_step switch.data matches 24 if score #auction_unsold_cs switch.data matches 300.. run function switch:competitive/auction/sale/unsold/step_24

