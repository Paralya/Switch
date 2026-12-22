
#> switch:competitive/reveal/rows/draw_8
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/rows/draw
#

scoreboard players set #layout switch.competitive 1
scoreboard players set #row_height switch.competitive 98
data modify storage switch:competitive filler set value "                                                                                                    "
data modify storage switch:competitive flight.y set from storage switch:competitive flight.rows[1]
execute if data storage switch:main selections[0] positioned -8.5 112.850 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:1,index:0}
execute if data storage switch:main selections[1] positioned -8.5 111.870 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:2,index:1}
execute if data storage switch:main selections[2] positioned -8.5 110.890 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:3,index:2}
execute if data storage switch:main selections[3] positioned -8.5 109.910 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:4,index:3}
execute if data storage switch:main selections[4] positioned -8.5 108.930 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:5,index:4}
execute if data storage switch:main selections[5] positioned -8.5 107.950 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:6,index:5}
execute if data storage switch:main selections[6] positioned -8.5 106.970 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:7,index:6}
execute if data storage switch:main selections[7] positioned -8.5 105.990 -35.6 run function switch:competitive/reveal/rows/draw_row_8 {slot:8,index:7}

