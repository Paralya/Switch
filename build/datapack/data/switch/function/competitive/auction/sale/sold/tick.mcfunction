
#> switch:competitive/auction/sale/sold/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/tick [ in switch:game ]
#

scoreboard players add #auction_sold_ticks switch.data 1
scoreboard players operation #auction_sold_cs switch.data = #auction_sold_ticks switch.data
scoreboard players operation #auction_sold_cs switch.data *= #5 switch.data
execute if score #auction_sold_step switch.data matches 0 if score #auction_sold_cs switch.data matches 5.. run function switch:competitive/auction/sale/sold/step_0
execute if score #auction_sold_step switch.data matches 1 if score #auction_sold_cs switch.data matches 5.. run function switch:competitive/auction/sale/sold/step_1
execute if score #auction_sold_step switch.data matches 2 if score #auction_sold_cs switch.data matches 10.. run function switch:competitive/auction/sale/sold/step_2
execute if score #auction_sold_step switch.data matches 3 if score #auction_sold_cs switch.data matches 15.. run function switch:competitive/auction/sale/sold/step_3
execute if score #auction_sold_step switch.data matches 4 if score #auction_sold_cs switch.data matches 20.. run function switch:competitive/auction/sale/sold/step_4
execute if score #auction_sold_step switch.data matches 5 if score #auction_sold_cs switch.data matches 25.. run function switch:competitive/auction/sale/sold/step_5
execute if score #auction_sold_step switch.data matches 6 if score #auction_sold_cs switch.data matches 30.. run function switch:competitive/auction/sale/sold/step_6
execute if score #auction_sold_step switch.data matches 7 if score #auction_sold_cs switch.data matches 35.. run function switch:competitive/auction/sale/sold/step_7
execute if score #auction_sold_step switch.data matches 8 if score #auction_sold_cs switch.data matches 40.. run function switch:competitive/auction/sale/sold/step_8
execute if score #auction_sold_step switch.data matches 9 if score #auction_sold_cs switch.data matches 50.. run function switch:competitive/auction/sale/sold/step_9
execute if score #auction_sold_step switch.data matches 10 if score #auction_sold_cs switch.data matches 60.. run function switch:competitive/auction/sale/sold/step_10
execute if score #auction_sold_step switch.data matches 11 if score #auction_sold_cs switch.data matches 70.. run function switch:competitive/auction/sale/sold/step_11
execute if score #auction_sold_step switch.data matches 12 if score #auction_sold_cs switch.data matches 70.. run function switch:competitive/auction/sale/sold/step_12
execute if score #auction_sold_step switch.data matches 13 if score #auction_sold_cs switch.data matches 80.. run function switch:competitive/auction/sale/sold/step_13
execute if score #auction_sold_step switch.data matches 14 if score #auction_sold_cs switch.data matches 100.. run function switch:competitive/auction/sale/sold/step_14
execute if score #auction_sold_step switch.data matches 15 if score #auction_sold_cs switch.data matches 115.. run function switch:competitive/auction/sale/sold/step_15
execute if score #auction_sold_step switch.data matches 16 if score #auction_sold_cs switch.data matches 120.. run function switch:competitive/auction/sale/sold/step_16
execute if score #auction_sold_step switch.data matches 17 if score #auction_sold_cs switch.data matches 125.. run function switch:competitive/auction/sale/sold/step_17
execute if score #auction_sold_step switch.data matches 18 if score #auction_sold_cs switch.data matches 135.. run function switch:competitive/auction/sale/sold/step_18
execute if score #auction_sold_step switch.data matches 19 if score #auction_sold_cs switch.data matches 140.. run function switch:competitive/auction/sale/sold/step_19
execute if score #auction_sold_step switch.data matches 20 if score #auction_sold_cs switch.data matches 145.. run function switch:competitive/auction/sale/sold/step_20
execute if score #auction_sold_step switch.data matches 21 if score #auction_sold_cs switch.data matches 150.. run function switch:competitive/auction/sale/sold/step_21
execute if score #auction_sold_step switch.data matches 22 if score #auction_sold_cs switch.data matches 150.. run function switch:competitive/auction/sale/sold/step_22
execute if score #auction_sold_step switch.data matches 23 if score #auction_sold_cs switch.data matches 160.. run function switch:competitive/auction/sale/sold/step_23
execute if score #auction_sold_step switch.data matches 24 if score #auction_sold_cs switch.data matches 180.. run function switch:competitive/auction/sale/sold/step_24
execute if score #auction_sold_step switch.data matches 25 if score #auction_sold_cs switch.data matches 190.. run function switch:competitive/auction/sale/sold/step_25
execute if score #auction_sold_step switch.data matches 26 if score #auction_sold_cs switch.data matches 205.. run function switch:competitive/auction/sale/sold/step_26
execute if score #auction_sold_step switch.data matches 27 if score #auction_sold_cs switch.data matches 220.. run function switch:competitive/auction/sale/sold/step_27
execute if score #auction_sold_step switch.data matches 28 if score #auction_sold_cs switch.data matches 220.. run function switch:competitive/auction/sale/sold/step_28
execute if score #auction_sold_step switch.data matches 29 if score #auction_sold_cs switch.data matches 235.. run function switch:competitive/auction/sale/sold/step_29
execute if score #auction_sold_step switch.data matches 30 if score #auction_sold_cs switch.data matches 490.. run function switch:competitive/auction/sale/sold/step_30

