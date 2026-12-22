
#> switch:competitive/reveal/draw/tick
#
# @within	switch:competitive/reveal/tick
#

scoreboard players add #reveal_draw_ticks switch.data 1
scoreboard players operation #reveal_draw_cs switch.data = #reveal_draw_ticks switch.data
scoreboard players operation #reveal_draw_cs switch.data *= #5 switch.data
execute if score #reveal_draw_step switch.data matches 0 if score #reveal_draw_cs switch.data matches 0.. run function switch:competitive/reveal/draw/step_0
execute if score #reveal_draw_step switch.data matches 1 if score #reveal_draw_cs switch.data matches 10.. run function switch:competitive/reveal/draw/step_1
execute if score #reveal_draw_step switch.data matches 2 if score #reveal_draw_cs switch.data matches 20.. run function switch:competitive/reveal/draw/step_2
execute if score #reveal_draw_step switch.data matches 3 if score #reveal_draw_cs switch.data matches 30.. run function switch:competitive/reveal/draw/step_3
execute if score #reveal_draw_step switch.data matches 4 if score #reveal_draw_cs switch.data matches 45.. run function switch:competitive/reveal/draw/step_4
execute if score #reveal_draw_step switch.data matches 5 if score #reveal_draw_cs switch.data matches 60.. run function switch:competitive/reveal/draw/step_5
execute if score #reveal_draw_step switch.data matches 6 if score #reveal_draw_cs switch.data matches 80.. run function switch:competitive/reveal/draw/step_6
execute if score #reveal_draw_step switch.data matches 7 if score #reveal_draw_cs switch.data matches 105.. run function switch:competitive/reveal/draw/step_7
execute if score #reveal_draw_step switch.data matches 8 if score #reveal_draw_cs switch.data matches 140.. run function switch:competitive/reveal/draw/step_8
execute if score #reveal_draw_step switch.data matches 9 if score #reveal_draw_cs switch.data matches 185.. run function switch:competitive/reveal/draw/step_9
execute if score #reveal_draw_step switch.data matches 10 if score #reveal_draw_cs switch.data matches 250.. run function switch:competitive/reveal/draw/step_10

