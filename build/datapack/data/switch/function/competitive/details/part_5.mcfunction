
#> switch:competitive/details/part_5
#
# @within	switch:competitive/details/part_4
#			switch:competitive/details/part_4 50t replace [ scheduled ]
#

execute unless score #state switch.competitive matches 3 run return 0
execute as @e[type=text_display,tag=switch.details.number] run function switch:competitive/details/conclude
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 1.6

