
#> switch:competitive/reveal/rows/draw_5
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/rows/draw
#

scoreboard players set #layout switch.competitive 0
data modify storage switch:competitive filler set value "                                                                   "
data modify storage switch:competitive flight.y set from storage switch:competitive flight.rows[0]
scoreboard players set #place_1 switch.competitive 0
scoreboard players set #to_place_1 switch.competitive 0
execute if score #sign_lang switch.competitive matches 0 run execute if data storage switch:main selections[0] positioned -8.5 112.550 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:1,index:0,lang:fr}
execute if score #sign_lang switch.competitive matches 1 run execute if data storage switch:main selections[0] positioned -8.5 112.550 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:1,index:0,lang:en}
scoreboard players set #place_2 switch.competitive 10000
scoreboard players set #to_place_2 switch.competitive 10000
execute if score #sign_lang switch.competitive matches 0 run execute if data storage switch:main selections[1] positioned -8.5 110.990 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:2,index:1,lang:fr}
execute if score #sign_lang switch.competitive matches 1 run execute if data storage switch:main selections[1] positioned -8.5 110.990 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:2,index:1,lang:en}
scoreboard players set #place_3 switch.competitive 20000
scoreboard players set #to_place_3 switch.competitive 20000
execute if score #sign_lang switch.competitive matches 0 run execute if data storage switch:main selections[2] positioned -8.5 109.430 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:3,index:2,lang:fr}
execute if score #sign_lang switch.competitive matches 1 run execute if data storage switch:main selections[2] positioned -8.5 109.430 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:3,index:2,lang:en}
scoreboard players set #place_4 switch.competitive 30000
scoreboard players set #to_place_4 switch.competitive 30000
execute if score #sign_lang switch.competitive matches 0 run execute if data storage switch:main selections[3] positioned -8.5 107.870 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:4,index:3,lang:fr}
execute if score #sign_lang switch.competitive matches 1 run execute if data storage switch:main selections[3] positioned -8.5 107.870 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:4,index:3,lang:en}
scoreboard players set #place_5 switch.competitive 40000
scoreboard players set #to_place_5 switch.competitive 40000
execute if score #sign_lang switch.competitive matches 0 run execute if data storage switch:main selections[4] positioned -8.5 106.310 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:5,index:4,lang:fr}
execute if score #sign_lang switch.competitive matches 1 run execute if data storage switch:main selections[4] positioned -8.5 106.310 -2035.6 run function switch:competitive/reveal/rows/draw_row {slot:5,index:4,lang:en}

