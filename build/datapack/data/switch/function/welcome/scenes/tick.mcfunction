
#> switch:welcome/scenes/tick
#
# @within	switch:welcome/tick
#

scoreboard players remove #welcome_actors switch.data 1
execute if score #welcome_dodge switch.data matches 1.. run function switch:welcome/scenes/dodge/tick
execute if score #welcome_dig switch.data matches 1.. run function switch:welcome/scenes/dig/tick
execute if score #welcome_shoot switch.data matches 1.. run function switch:welcome/scenes/shoot/tick
execute if score #welcome_betray switch.data matches 1.. run function switch:welcome/scenes/betray/tick
execute if score #welcome_pillars switch.data matches 1.. run function switch:welcome/scenes/pillars/tick
execute if score #welcome_survive switch.data matches 1.. run function switch:welcome/scenes/survive/tick
execute if score #welcome_actors switch.data matches 0 run data remove storage switch:welcome frames

