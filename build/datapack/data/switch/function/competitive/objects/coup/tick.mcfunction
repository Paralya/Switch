
#> switch:competitive/objects/coup/tick
#
# @within	switch:competitive/tick
#

scoreboard players add #coup_ticks switch.data 1
scoreboard players operation #coup_cs switch.data = #coup_ticks switch.data
scoreboard players operation #coup_cs switch.data *= #5 switch.data
execute if score #coup_step switch.data matches 0 if score #coup_cs switch.data matches 5.. run function switch:competitive/objects/coup/step_0
execute if score #coup_step switch.data matches 1 if score #coup_cs switch.data matches 100.. run function switch:competitive/objects/coup/step_1
execute if score #coup_step switch.data matches 2 if score #coup_cs switch.data matches 150.. run function switch:competitive/objects/coup/step_2
execute if score #coup_step switch.data matches 3 if score #coup_cs switch.data matches 200.. run function switch:competitive/objects/coup/step_3
execute if score #coup_step switch.data matches 4 if score #coup_cs switch.data matches 250.. run function switch:competitive/objects/coup/step_4
execute if score #coup_step switch.data matches 5 if score #coup_cs switch.data matches 300.. run function switch:competitive/objects/coup/step_5
execute if score #coup_step switch.data matches 6 if score #coup_cs switch.data matches 350.. run function switch:competitive/objects/coup/step_6
execute if score #coup_step switch.data matches 7 if score #coup_cs switch.data matches 400.. run function switch:competitive/objects/coup/step_7

