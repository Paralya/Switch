
#> switch:welcome/choice/fell
#
# @executed	positioned ~ 97.5 ~
#
# @within	switch:welcome/choice/tick [ positioned ~ 97.5 ~ ]
#

scoreboard players add @s switch.welcome 40
execute if score @s switch.welcome matches -40.. run return run scoreboard players set @s switch.welcome -40
tp @s ~ ~ ~

