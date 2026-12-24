
#> switch:competitive/details/part_3
#
# @within	switch:competitive/details/part_2
#			switch:competitive/details/part_2 50t replace [ scheduled ]
#

execute unless score #state switch.competitive matches 3 run return 0
execute if score #any_converted switch.competitive matches ..0 run return run function switch:competitive/details/part_4
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ gagnés en jeu      ", "color": "#8FC7E8"}, {"text": "■ volés      ", "color": "#8CF03C"}, {"text": "■ achetés      ", "color": "#FF9A3C"}, {"text": "■ convertis      ", "color": "#FFE04A"}]
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ won in games      ", "color": "#8FC7E8"}, {"text": "■ stolen      ", "color": "#8CF03C"}, {"text": "■ bought      ", "color": "#FF9A3C"}, {"text": "■ converted      ", "color": "#FFE04A"}]
execute as @e[type=block_display,tag=switch.details.converted] run function switch:competitive/details/grow
execute as @e[type=text_display,tag=switch.details.number] run function switch:competitive/details/add_converted
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.chime ambient @s ~ ~ ~ 0.6 1.4
schedule function switch:competitive/details/part_4 50t replace

