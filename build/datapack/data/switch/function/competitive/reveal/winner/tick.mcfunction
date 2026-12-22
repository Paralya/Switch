
#> switch:competitive/reveal/winner/tick
#
# @within	switch:competitive/reveal/tick
#

scoreboard players add #reveal_winner_ticks switch.data 1
scoreboard players operation #reveal_winner_cs switch.data = #reveal_winner_ticks switch.data
scoreboard players operation #reveal_winner_cs switch.data *= #5 switch.data
execute if score #reveal_winner_step switch.data matches 0 if score #reveal_winner_cs switch.data matches 0.. run function switch:competitive/reveal/winner/step_0
execute if score #reveal_winner_step switch.data matches 1 if score #reveal_winner_cs switch.data matches 70.. run function switch:competitive/reveal/winner/step_1
execute if score #reveal_winner_step switch.data matches 2 if score #reveal_winner_cs switch.data matches 70.. run function switch:competitive/reveal/winner/step_2
execute if score #reveal_winner_step switch.data matches 3 if score #reveal_winner_cs switch.data matches 70.. run function switch:competitive/reveal/winner/step_3
execute if score #reveal_winner_step switch.data matches 4 if score #reveal_winner_cs switch.data matches 70.. run function switch:competitive/reveal/winner/step_4
execute if score #reveal_winner_step switch.data matches 5 if score #reveal_winner_cs switch.data matches 75.. run function switch:competitive/reveal/winner/step_5
execute if score #reveal_winner_step switch.data matches 6 if score #reveal_winner_cs switch.data matches 100.. run function switch:competitive/reveal/winner/step_6
execute if score #reveal_winner_step switch.data matches 7 if score #reveal_winner_cs switch.data matches 110.. run function switch:competitive/reveal/winner/step_7
execute if score #reveal_winner_step switch.data matches 8 if score #reveal_winner_cs switch.data matches 130.. run function switch:competitive/reveal/winner/step_8
execute if score #reveal_winner_step switch.data matches 9 if score #reveal_winner_cs switch.data matches 150.. run function switch:competitive/reveal/winner/step_9
execute if score #reveal_winner_step switch.data matches 10 if score #reveal_winner_cs switch.data matches 150.. run function switch:competitive/reveal/winner/step_10
execute if score #reveal_winner_step switch.data matches 11 if score #reveal_winner_cs switch.data matches 170.. run function switch:competitive/reveal/winner/step_11
execute if score #reveal_winner_step switch.data matches 12 if score #reveal_winner_cs switch.data matches 190.. run function switch:competitive/reveal/winner/step_12
execute if score #reveal_winner_step switch.data matches 13 if score #reveal_winner_cs switch.data matches 230.. run function switch:competitive/reveal/winner/step_13
execute if score #reveal_winner_step switch.data matches 14 if score #reveal_winner_cs switch.data matches 250.. run function switch:competitive/reveal/winner/step_14
execute if score #reveal_winner_step switch.data matches 15 if score #reveal_winner_cs switch.data matches 260.. run function switch:competitive/reveal/winner/step_15
execute if score #reveal_winner_step switch.data matches 16 if score #reveal_winner_cs switch.data matches 420.. run function switch:competitive/reveal/winner/step_16

