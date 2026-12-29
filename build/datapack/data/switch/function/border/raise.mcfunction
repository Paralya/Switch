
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

tellraw @a[scores={switch.lang=0},tag=!detached] [{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" La zone se referme dans 30 secondes, rapprochez-vous du centre !","color":"#FFE60A"}]
tellraw @a[scores={switch.lang=1},tag=!detached] [{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" The zone closes in 30 seconds, head for the center!","color":"#FFE60A"}]
execute as @a[tag=!detached] at @s run playsound minecraft:block.beacon.activate ambient @s ~ ~ ~ 1 0.6

