
#> switch:border/raise
#
# @within	switch:border/second
#

function switch:border/summon with storage switch:border area
function switch:border/scale with storage switch:border zone
execute store result score #border_born switch.data run time query gametime
scoreboard players set #border_day switch.data 24000
scoreboard players operation #border_born switch.data %= #border_day switch.data
execute as @e[type=item_display,tag=switch.border] store result entity @s item.components."minecraft:custom_model_data".colors[0] int 1 run scoreboard players get #border_born switch.data

