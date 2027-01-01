
#> switch:modes/sus_ouistiti/rise_lava
#
# @within	switch:modes/sus_ouistiti/second
#

scoreboard players add #lava_y switch.data 1
scoreboard players set #lava_delay switch.data 5
execute if score #lava_y switch.data matches 180.. run scoreboard players set #lava_delay switch.data 30
execute store result storage switch:temp sus_ouistiti.y int 1 run scoreboard players get #lava_y switch.data
function switch:modes/sus_ouistiti/fill_lava with storage switch:temp sus_ouistiti

