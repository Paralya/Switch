
#> switch:welcome/departure/full
#
# @within	switch:welcome/departure/tick
#

scoreboard players operation #welcome_waited switch.data > @a[scores={switch.welcome=999..1670}] switch.welcome
scoreboard players remove #welcome_waited switch.data 999
scoreboard players operation #welcome_waited switch.data /= #welcome_maps switch.data

