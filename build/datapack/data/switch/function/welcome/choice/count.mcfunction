
#> switch:welcome/choice/count
#
# @executed	as the player & at current position
#
# @within	switch:welcome/choice/accept
#			switch:welcome/choice/wait
#

execute store result score #welcome_now switch.data run time query gametime
scoreboard players operation #welcome_wait switch.data = #welcome_left switch.data
scoreboard players add #welcome_wait switch.data 114
scoreboard players operation #welcome_wait switch.data -= #welcome_now switch.data

