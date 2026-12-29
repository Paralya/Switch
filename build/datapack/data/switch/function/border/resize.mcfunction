
#> switch:border/resize
#
# @within	switch:border/advance
#			switch:border/measure
#

scoreboard players operation #border_corner switch.data = #border_x switch.data
execute store result storage switch:border zone.west double 0.01 run scoreboard players operation #border_corner switch.data -= #border_half switch.data
scoreboard players operation #border_corner switch.data = #border_z switch.data
execute store result storage switch:border zone.north double 0.01 run scoreboard players operation #border_corner switch.data -= #border_half switch.data
execute store result storage switch:border zone.width double 0.02 run scoreboard players get #border_half switch.data
scoreboard players operation #border_corner switch.data = #border_half switch.data
execute store result storage switch:border zone.size double 0.02 run scoreboard players remove #border_corner switch.data 50

