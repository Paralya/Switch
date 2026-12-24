
#> switch:competitive/details/part_1
#
# @within	switch:competitive/details/part_0
#			switch:competitive/details/part_0 50t replace [ scheduled ]
#

execute unless score #state switch.competitive matches 3 run return 0
execute if score #any_taken switch.competitive matches ..0 run return run function switch:competitive/details/part_2
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ gagnés en jeu      ", "color": "#8FC7E8"}, {"text": "■ volés      ", "color": "#8CF03C"}]
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ won in games      ", "color": "#8FC7E8"}, {"text": "■ stolen      ", "color": "#8CF03C"}]
execute as @e[type=block_display,tag=switch.details.taken] run function switch:competitive/details/grow
execute as @e[type=text_display,tag=switch.details.number] run function switch:competitive/details/add_taken
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.chime ambient @s ~ ~ ~ 0.6 1.0
schedule function switch:competitive/details/part_2 50t replace

