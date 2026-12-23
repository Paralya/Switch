
#> switch:competitive/stalls/papers/boost/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/main [ in switch:game ]
#

scoreboard players add #shop_boost_ticks switch.data 1
scoreboard players operation #shop_boost_cs switch.data = #shop_boost_ticks switch.data
scoreboard players operation #shop_boost_cs switch.data *= #5 switch.data
execute if score #shop_boost_step switch.data matches 0 if score #shop_boost_cs switch.data matches 5.. run function switch:competitive/stalls/papers/boost/step_0
execute if score #shop_boost_step switch.data matches 1 if score #shop_boost_cs switch.data matches 5.. run function switch:competitive/stalls/papers/boost/step_1
execute if score #shop_boost_step switch.data matches 2 if score #shop_boost_cs switch.data matches 15.. run function switch:competitive/stalls/papers/boost/step_2
execute if score #shop_boost_step switch.data matches 3 if score #shop_boost_cs switch.data matches 25.. run function switch:competitive/stalls/papers/boost/step_3
execute if score #shop_boost_step switch.data matches 4 if score #shop_boost_cs switch.data matches 35.. run function switch:competitive/stalls/papers/boost/step_4
execute if score #shop_boost_step switch.data matches 5 if score #shop_boost_cs switch.data matches 45.. run function switch:competitive/stalls/papers/boost/step_5
execute if score #shop_boost_step switch.data matches 6 if score #shop_boost_cs switch.data matches 45.. run function switch:competitive/stalls/papers/boost/step_6
execute if score #shop_boost_step switch.data matches 7 if score #shop_boost_cs switch.data matches 45.. run function switch:competitive/stalls/papers/boost/step_7
execute if score #shop_boost_step switch.data matches 8 if score #shop_boost_cs switch.data matches 55.. run function switch:competitive/stalls/papers/boost/step_8
execute if score #shop_boost_step switch.data matches 9 if score #shop_boost_cs switch.data matches 55.. run function switch:competitive/stalls/papers/boost/step_9
execute if score #shop_boost_step switch.data matches 10 if score #shop_boost_cs switch.data matches 65.. run function switch:competitive/stalls/papers/boost/step_10
execute if score #shop_boost_step switch.data matches 11 if score #shop_boost_cs switch.data matches 65.. run function switch:competitive/stalls/papers/boost/step_11
execute if score #shop_boost_step switch.data matches 12 if score #shop_boost_cs switch.data matches 65.. run function switch:competitive/stalls/papers/boost/step_12
execute if score #shop_boost_step switch.data matches 13 if score #shop_boost_cs switch.data matches 75.. run function switch:competitive/stalls/papers/boost/step_13
execute if score #shop_boost_step switch.data matches 14 if score #shop_boost_cs switch.data matches 75.. run function switch:competitive/stalls/papers/boost/step_14
execute if score #shop_boost_step switch.data matches 15 if score #shop_boost_cs switch.data matches 85.. run function switch:competitive/stalls/papers/boost/step_15
execute if score #shop_boost_step switch.data matches 16 if score #shop_boost_cs switch.data matches 85.. run function switch:competitive/stalls/papers/boost/step_16
execute if score #shop_boost_step switch.data matches 17 if score #shop_boost_cs switch.data matches 230.. run function switch:competitive/stalls/papers/boost/step_17
execute if score #shop_boost_step switch.data matches 18 if score #shop_boost_cs switch.data matches 230.. run function switch:competitive/stalls/papers/boost/step_18
execute if score #shop_boost_step switch.data matches 19 if score #shop_boost_cs switch.data matches 240.. run function switch:competitive/stalls/papers/boost/step_19
execute if score #shop_boost_step switch.data matches 20 if score #shop_boost_cs switch.data matches 240.. run function switch:competitive/stalls/papers/boost/step_20
execute if score #shop_boost_step switch.data matches 21 if score #shop_boost_cs switch.data matches 250.. run function switch:competitive/stalls/papers/boost/step_21
execute if score #shop_boost_step switch.data matches 22 if score #shop_boost_cs switch.data matches 250.. run function switch:competitive/stalls/papers/boost/step_22
execute if score #shop_boost_step switch.data matches 23 if score #shop_boost_cs switch.data matches 250.. run function switch:competitive/stalls/papers/boost/step_23
execute if score #shop_boost_step switch.data matches 24 if score #shop_boost_cs switch.data matches 260.. run function switch:competitive/stalls/papers/boost/step_24
execute if score #shop_boost_step switch.data matches 25 if score #shop_boost_cs switch.data matches 260.. run function switch:competitive/stalls/papers/boost/step_25
execute if score #shop_boost_step switch.data matches 26 if score #shop_boost_cs switch.data matches 260.. run function switch:competitive/stalls/papers/boost/step_26
execute if score #shop_boost_step switch.data matches 27 if score #shop_boost_cs switch.data matches 270.. run function switch:competitive/stalls/papers/boost/step_27
execute if score #shop_boost_step switch.data matches 28 if score #shop_boost_cs switch.data matches 280.. run function switch:competitive/stalls/papers/boost/step_28
execute if score #shop_boost_step switch.data matches 29 if score #shop_boost_cs switch.data matches 350.. run function switch:competitive/stalls/papers/boost/step_29

