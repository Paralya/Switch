
#> switch:competitive/stalls/papers/triple/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/main [ in switch:game ]
#

scoreboard players add #shop_triple_ticks switch.data 1
scoreboard players operation #shop_triple_cs switch.data = #shop_triple_ticks switch.data
scoreboard players operation #shop_triple_cs switch.data *= #5 switch.data
execute if score #shop_triple_step switch.data matches 0 if score #shop_triple_cs switch.data matches 5.. run function switch:competitive/stalls/papers/triple/step_0
execute if score #shop_triple_step switch.data matches 1 if score #shop_triple_cs switch.data matches 5.. run function switch:competitive/stalls/papers/triple/step_1
execute if score #shop_triple_step switch.data matches 2 if score #shop_triple_cs switch.data matches 15.. run function switch:competitive/stalls/papers/triple/step_2
execute if score #shop_triple_step switch.data matches 3 if score #shop_triple_cs switch.data matches 25.. run function switch:competitive/stalls/papers/triple/step_3
execute if score #shop_triple_step switch.data matches 4 if score #shop_triple_cs switch.data matches 35.. run function switch:competitive/stalls/papers/triple/step_4
execute if score #shop_triple_step switch.data matches 5 if score #shop_triple_cs switch.data matches 45.. run function switch:competitive/stalls/papers/triple/step_5
execute if score #shop_triple_step switch.data matches 6 if score #shop_triple_cs switch.data matches 50.. run function switch:competitive/stalls/papers/triple/step_6
execute if score #shop_triple_step switch.data matches 7 if score #shop_triple_cs switch.data matches 50.. run function switch:competitive/stalls/papers/triple/step_7
execute if score #shop_triple_step switch.data matches 8 if score #shop_triple_cs switch.data matches 55.. run function switch:competitive/stalls/papers/triple/step_8
execute if score #shop_triple_step switch.data matches 9 if score #shop_triple_cs switch.data matches 60.. run function switch:competitive/stalls/papers/triple/step_9
execute if score #shop_triple_step switch.data matches 10 if score #shop_triple_cs switch.data matches 60.. run function switch:competitive/stalls/papers/triple/step_10
execute if score #shop_triple_step switch.data matches 11 if score #shop_triple_cs switch.data matches 70.. run function switch:competitive/stalls/papers/triple/step_11
execute if score #shop_triple_step switch.data matches 12 if score #shop_triple_cs switch.data matches 80.. run function switch:competitive/stalls/papers/triple/step_12
execute if score #shop_triple_step switch.data matches 13 if score #shop_triple_cs switch.data matches 90.. run function switch:competitive/stalls/papers/triple/step_13
execute if score #shop_triple_step switch.data matches 14 if score #shop_triple_cs switch.data matches 95.. run function switch:competitive/stalls/papers/triple/step_14
execute if score #shop_triple_step switch.data matches 15 if score #shop_triple_cs switch.data matches 95.. run function switch:competitive/stalls/papers/triple/step_15
execute if score #shop_triple_step switch.data matches 16 if score #shop_triple_cs switch.data matches 100.. run function switch:competitive/stalls/papers/triple/step_16
execute if score #shop_triple_step switch.data matches 17 if score #shop_triple_cs switch.data matches 105.. run function switch:competitive/stalls/papers/triple/step_17
execute if score #shop_triple_step switch.data matches 18 if score #shop_triple_cs switch.data matches 105.. run function switch:competitive/stalls/papers/triple/step_18
execute if score #shop_triple_step switch.data matches 19 if score #shop_triple_cs switch.data matches 115.. run function switch:competitive/stalls/papers/triple/step_19
execute if score #shop_triple_step switch.data matches 20 if score #shop_triple_cs switch.data matches 125.. run function switch:competitive/stalls/papers/triple/step_20
execute if score #shop_triple_step switch.data matches 21 if score #shop_triple_cs switch.data matches 135.. run function switch:competitive/stalls/papers/triple/step_21
execute if score #shop_triple_step switch.data matches 22 if score #shop_triple_cs switch.data matches 145.. run function switch:competitive/stalls/papers/triple/step_22
execute if score #shop_triple_step switch.data matches 23 if score #shop_triple_cs switch.data matches 150.. run function switch:competitive/stalls/papers/triple/step_23
execute if score #shop_triple_step switch.data matches 24 if score #shop_triple_cs switch.data matches 230.. run function switch:competitive/stalls/papers/triple/step_24
execute if score #shop_triple_step switch.data matches 25 if score #shop_triple_cs switch.data matches 230.. run function switch:competitive/stalls/papers/triple/step_25
execute if score #shop_triple_step switch.data matches 26 if score #shop_triple_cs switch.data matches 230.. run function switch:competitive/stalls/papers/triple/step_26
execute if score #shop_triple_step switch.data matches 27 if score #shop_triple_cs switch.data matches 240.. run function switch:competitive/stalls/papers/triple/step_27
execute if score #shop_triple_step switch.data matches 28 if score #shop_triple_cs switch.data matches 240.. run function switch:competitive/stalls/papers/triple/step_28
execute if score #shop_triple_step switch.data matches 29 if score #shop_triple_cs switch.data matches 240.. run function switch:competitive/stalls/papers/triple/step_29
execute if score #shop_triple_step switch.data matches 30 if score #shop_triple_cs switch.data matches 250.. run function switch:competitive/stalls/papers/triple/step_30
execute if score #shop_triple_step switch.data matches 31 if score #shop_triple_cs switch.data matches 250.. run function switch:competitive/stalls/papers/triple/step_31
execute if score #shop_triple_step switch.data matches 32 if score #shop_triple_cs switch.data matches 250.. run function switch:competitive/stalls/papers/triple/step_32
execute if score #shop_triple_step switch.data matches 33 if score #shop_triple_cs switch.data matches 260.. run function switch:competitive/stalls/papers/triple/step_33
execute if score #shop_triple_step switch.data matches 34 if score #shop_triple_cs switch.data matches 260.. run function switch:competitive/stalls/papers/triple/step_34
execute if score #shop_triple_step switch.data matches 35 if score #shop_triple_cs switch.data matches 260.. run function switch:competitive/stalls/papers/triple/step_35
execute if score #shop_triple_step switch.data matches 36 if score #shop_triple_cs switch.data matches 270.. run function switch:competitive/stalls/papers/triple/step_36
execute if score #shop_triple_step switch.data matches 37 if score #shop_triple_cs switch.data matches 270.. run function switch:competitive/stalls/papers/triple/step_37
execute if score #shop_triple_step switch.data matches 38 if score #shop_triple_cs switch.data matches 270.. run function switch:competitive/stalls/papers/triple/step_38
execute if score #shop_triple_step switch.data matches 39 if score #shop_triple_cs switch.data matches 280.. run function switch:competitive/stalls/papers/triple/step_39
execute if score #shop_triple_step switch.data matches 40 if score #shop_triple_cs switch.data matches 280.. run function switch:competitive/stalls/papers/triple/step_40
execute if score #shop_triple_step switch.data matches 41 if score #shop_triple_cs switch.data matches 280.. run function switch:competitive/stalls/papers/triple/step_41
execute if score #shop_triple_step switch.data matches 42 if score #shop_triple_cs switch.data matches 290.. run function switch:competitive/stalls/papers/triple/step_42
execute if score #shop_triple_step switch.data matches 43 if score #shop_triple_cs switch.data matches 290.. run function switch:competitive/stalls/papers/triple/step_43
execute if score #shop_triple_step switch.data matches 44 if score #shop_triple_cs switch.data matches 290.. run function switch:competitive/stalls/papers/triple/step_44
execute if score #shop_triple_step switch.data matches 45 if score #shop_triple_cs switch.data matches 350.. run function switch:competitive/stalls/papers/triple/step_45

