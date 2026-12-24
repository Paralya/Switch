
#> switch:competitive/details/part_4
#
# @within	switch:competitive/details/part_3
#			switch:competitive/details/part_3 50t replace [ scheduled ]
#

execute unless score #state switch.competitive matches 3 run return 0
execute if score #any_lost switch.competitive matches ..0 run return run function switch:competitive/details/part_5
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ gagnés en jeu      ", "color": "#8FC7E8"}, {"text": "■ volés      ", "color": "#8CF03C"}, {"text": "■ achetés      ", "color": "#FF9A3C"}, {"text": "■ convertis      ", "color": "#FFE04A"}, {"text": "■ perdus      ", "color": "#FF8A8A"}]
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[type=text_display,tag=switch.details.legend,limit=1] text set value ["", {"text": "■ won in games      ", "color": "#8FC7E8"}, {"text": "■ stolen      ", "color": "#8CF03C"}, {"text": "■ bought      ", "color": "#FF9A3C"}, {"text": "■ converted      ", "color": "#FFE04A"}, {"text": "■ lost      ", "color": "#FF8A8A"}]
execute as @e[type=block_display,tag=switch.details.lost] run function switch:competitive/details/grow
execute as @e[type=text_display,tag=switch.details.number] run function switch:competitive/details/add_lost
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.chime ambient @s ~ ~ ~ 0.6 1.6
schedule function switch:competitive/details/part_5 50t replace

