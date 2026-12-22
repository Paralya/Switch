
#> switch:competitive/reveal/rows/draw_5
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/rows/draw
#

scoreboard players set #layout switch.competitive 0
scoreboard players set #row_height switch.competitive 156
data modify storage switch:competitive filler set value "                                                                   "
data modify storage switch:competitive flight.y set from storage switch:competitive flight.rows[0]
execute if data storage switch:main selections[0] positioned -8.5 112.550 -35.6 run function switch:competitive/reveal/rows/draw_row_5 {slot:1,index:0}
execute if data storage switch:main selections[1] positioned -8.5 110.990 -35.6 run function switch:competitive/reveal/rows/draw_row_5 {slot:2,index:1}
execute if data storage switch:main selections[2] positioned -8.5 109.430 -35.6 run function switch:competitive/reveal/rows/draw_row_5 {slot:3,index:2}
execute if data storage switch:main selections[3] positioned -8.5 107.870 -35.6 run function switch:competitive/reveal/rows/draw_row_5 {slot:4,index:3}
execute if data storage switch:main selections[4] positioned -8.5 106.310 -35.6 run function switch:competitive/reveal/rows/draw_row_5 {slot:5,index:4}

