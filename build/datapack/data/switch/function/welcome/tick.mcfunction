
#> switch:welcome/tick
#
# @within	switch:tick
#

scoreboard players remove #welcome_open switch.data 1
execute if score #welcome_strip switch.data matches ..92 run function switch:welcome/spread
execute if score #welcome_actors switch.data matches 1.. run function switch:welcome/scenes/tick
execute if score #tick switch.data matches 10 run function switch:welcome/choice/sweep
execute if score #welcome_open switch.data matches ..0 run function switch:welcome/close

