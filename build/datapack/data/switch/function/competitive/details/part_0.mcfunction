
#> switch:competitive/details/part_0
#
# @within	switch:competitive/details/start 120t replace [ scheduled ]
#

execute unless score #state switch.competitive matches 3 run return 0
execute if score #any_won switch.competitive matches ..0 run return run function switch:competitive/details/part_1
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ gagnés en jeu      ", "color": "#8FC7E8"}]
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ won in games      ", "color": "#8FC7E8"}]
execute as @e[type=block_display,tag=switch.details.won] run function switch:competitive/details/grow
execute as @e[type=text_display,tag=switch.details.number] run function switch:competitive/details/add_won
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.chime ambient @s ~ ~ ~ 0.6 0.8
schedule function switch:competitive/details/part_1 50t replace

