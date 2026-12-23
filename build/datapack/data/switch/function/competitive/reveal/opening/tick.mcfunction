
#> switch:competitive/reveal/opening/tick
#
# @within	switch:competitive/reveal/tick
#

scoreboard players add #reveal_opening_ticks switch.data 1
scoreboard players operation #reveal_opening_cs switch.data = #reveal_opening_ticks switch.data
scoreboard players operation #reveal_opening_cs switch.data *= #5 switch.data
execute if score #reveal_opening_step switch.data matches 0 if score #reveal_opening_cs switch.data matches 30.. run function switch:competitive/reveal/opening/step_0
execute if score #reveal_opening_step switch.data matches 1 if score #reveal_opening_cs switch.data matches 120.. run function switch:competitive/reveal/opening/step_1
execute if score #reveal_opening_step switch.data matches 2 if score #reveal_opening_cs switch.data matches 135.. run function switch:competitive/reveal/opening/step_2
execute if score #reveal_opening_step switch.data matches 3 if score #reveal_opening_cs switch.data matches 150.. run function switch:competitive/reveal/opening/step_3
execute if score #reveal_opening_step switch.data matches 4 if score #reveal_opening_cs switch.data matches 165.. run function switch:competitive/reveal/opening/step_4
execute if score #reveal_opening_step switch.data matches 5 if score #reveal_opening_cs switch.data matches 180.. run function switch:competitive/reveal/opening/step_5
execute if score #reveal_opening_step switch.data matches 6 if score #reveal_opening_cs switch.data matches 195.. run function switch:competitive/reveal/opening/step_6
execute if score #reveal_opening_step switch.data matches 7 if score #reveal_opening_cs switch.data matches 210.. run function switch:competitive/reveal/opening/step_7
execute if score #reveal_opening_step switch.data matches 8 if score #reveal_opening_cs switch.data matches 225.. run function switch:competitive/reveal/opening/step_8
execute if score #reveal_opening_step switch.data matches 9 if score #reveal_opening_cs switch.data matches 270.. run function switch:competitive/reveal/opening/step_9

