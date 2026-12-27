
#> switch:welcome/departure/tick
#
# @within	switch:welcome/tick
#

execute store result score #welcome_waited switch.data run time query gametime
execute unless entity @a[scores={switch.welcome=999..1670}] run scoreboard players operation #welcome_left switch.data = #welcome_waited switch.data
scoreboard players operation #welcome_waited switch.data -= #welcome_left switch.data
scoreboard players operation #welcome_waited switch.data %= #welcome_stay switch.data
execute if score #welcome_waited switch.data matches 0 as @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] at @s run function switch:welcome/departure/find

execute store result score #welcome_travelling switch.data if entity @a[scores={switch.welcome=999..1670}]
execute if score #welcome_travelling switch.data matches 6 run function switch:welcome/departure/full
function switch:welcome/departure/gauge/10
function switch:welcome/departure/gauge/11

