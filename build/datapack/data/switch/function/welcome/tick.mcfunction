
#> switch:welcome/tick
#
# @within	switch:tick
#

execute if entity @a[scores={switch.welcome=1000..1818}] run schedule function switch:welcome/moves 1t

scoreboard players remove #welcome_open switch.data 1
scoreboard players set #welcome_landed switch.data 0
execute if score #welcome_strip switch.data matches ..182 run function switch:welcome/spread
execute if entity @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] run function switch:welcome/departure/tick
execute if score #tick switch.data matches 10 run function switch:welcome/choice/sweep
execute if score #welcome_open switch.data matches ..0 run function switch:welcome/close

