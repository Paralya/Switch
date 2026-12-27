
#> switch:engine/landing/second
#
# @within	switch:engine/signals/second
#

scoreboard players remove #landing switch.data 1
execute if score #landing switch.data matches 0 run function switch:engine/landing/end

