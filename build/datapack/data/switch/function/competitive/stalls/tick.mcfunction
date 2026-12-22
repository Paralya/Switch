
#> switch:competitive/stalls/tick
#
# @within	switch:competitive/tick
#

execute if score #engine_state switch.data matches 3 run return 0
scoreboard players add #turn switch.competitive 1
execute if score #turn switch.competitive matches ..9 run return 0
scoreboard players set #turn switch.competitive 0
execute as @e[type=item_display,tag=switch.competitive.stall.item] at @s run tp @s ~ ~ ~ ~18 ~

