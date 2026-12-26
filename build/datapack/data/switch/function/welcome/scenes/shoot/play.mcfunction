
#> switch:welcome/scenes/shoot/play
#
# @executed	as @e[tag=switch.welcome.actor,distance=..48] & at @s
#
# @within	switch:welcome/scenes/shoot/tick [ as @e[tag=switch.welcome.actor,distance=..48] & at @s ]
#

execute unless score @s switch.data matches 0.. store result score @s switch.data run data get entity @s data.start
execute store result storage switch:welcome step.frame int 1 run scoreboard players add @s switch.data 1
function switch:welcome/scenes/shoot/find with storage switch:welcome step
function switch:welcome/scenes/move with storage switch:welcome step
execute at @s run function switch:welcome/scenes/shoot/act

