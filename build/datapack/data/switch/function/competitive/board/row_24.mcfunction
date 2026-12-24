
#> switch:competitive/board/row_24
#
# @executed	positioned -8.500 112.550 -2035.9
#
# @within	switch:competitive/board/draw_24 with storage switch:competitive temp.rows[0] [ positioned -8.500 112.550 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[1] [ positioned -8.500 111.910 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[2] [ positioned -8.500 111.270 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[3] [ positioned -8.500 110.630 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[4] [ positioned -8.500 109.990 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[5] [ positioned -8.500 109.350 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[6] [ positioned -8.500 108.710 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[7] [ positioned -8.500 108.070 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[8] [ positioned -8.500 107.430 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[9] [ positioned -8.500 106.790 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[10] [ positioned -8.500 106.150 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[11] [ positioned -8.500 105.510 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[12] [ positioned 0.750 112.550 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[13] [ positioned 0.750 111.910 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[14] [ positioned 0.750 111.270 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[15] [ positioned 0.750 110.630 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[16] [ positioned 0.750 109.990 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[17] [ positioned 0.750 109.350 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[18] [ positioned 0.750 108.710 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[19] [ positioned 0.750 108.070 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[20] [ positioned 0.750 107.430 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[21] [ positioned 0.750 106.790 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[22] [ positioned 0.750 106.150 -2035.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[23] [ positioned 0.750 105.510 -2035.9 ]
#
# @args		place (unknown)
#			color (unknown)
#			members (unknown)
#			marks (unknown)
#			item (unknown)
#			group (unknown)
#			points (unknown)
#			bar (unknown)
#			share (unknown)
#

$data modify storage switch:competitive temp.names set value ["",{text:"$(place)  ",color:"$(color)",bold:true}]
$data modify storage switch:competitive temp.members set value $(members)
$data modify storage switch:competitive temp.marks set value $(marks)
execute store result score #cells switch.competitive if data storage switch:competitive temp.members[]
execute if data storage switch:competitive temp.marks[1] run scoreboard players add #cells switch.competitive 1
execute if score #cells switch.competitive matches 1 run data modify storage switch:competitive temp merge value {"scale": "1.100", "spaces": "                                                                                ", "indent": "   ", "drop": "-0.275"}
execute if score #cells switch.competitive matches 2 run data modify storage switch:competitive temp merge value {"scale": "1.100", "spaces": "                                                                                ", "indent": "   ", "drop": "-0.275"}
execute if score #cells switch.competitive matches 3 run data modify storage switch:competitive temp merge value {"scale": "0.983", "spaces": "                                                                                         ", "indent": "   ", "drop": "-0.234"}
execute if score #cells switch.competitive matches 4 run data modify storage switch:competitive temp merge value {"scale": "0.780", "spaces": "                                                                                                                ", "indent": "    ", "drop": "-0.163"}
execute if score #cells switch.competitive matches 5 run data modify storage switch:competitive temp merge value {"scale": "0.646", "spaces": "                                                                                                                                       ", "indent": "     ", "drop": "-0.116"}
execute if score #cells switch.competitive matches 6 run data modify storage switch:competitive temp merge value {"scale": "0.552", "spaces": "                                                                                                                                                               ", "indent": "     ", "drop": "-0.083"}
execute if score #cells switch.competitive matches 7 run data modify storage switch:competitive temp merge value {"scale": "0.481", "spaces": "                                                                                                                                                                                      ", "indent": "      ", "drop": "-0.058"}
function switch:competitive/board/add_name with storage switch:competitive temp.members[0]
function switch:competitive/board/names_24 with storage switch:competitive temp
$summon item_display ~0.134 ~0.166 ~0.05 {Tags:["switch.competitive.board","global.ignore.kill"],item:$(item),item_display:"fixed",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.384f,0.384f,0.384f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~ ~-0.179 ~-0.03 {Tags:["switch.competitive.board","global.ignore.kill"],block_state:"gray_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[8.750f,0.122f,0.02f]}}

# At the end, the points and the bar show where the points come from
$execute if score #state switch.competitive matches 3 run return run function switch:competitive/details/score_24 {group:$(group)}
$summon text_display ~4.375 ~-0.275 ~0.03 {Tags:["switch.competitive.board","global.ignore.kill"],alignment:"right",background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.1f,1.1f,1.1f],right_rotation:[0f,0f,0f,1f]},text:["",$(marks),{text:"$(points) pts",color:"$(color)",bold:true},"\n                                                                                "]}
$summon block_display ~ ~-0.179 ~0 {Tags:["switch.competitive.board","global.ignore.kill","switch.competitive.board.bar"],block_state:"$(bar)",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.01f,0.122f,0.02f]}}
$scoreboard players set @n[type=block_display,tag=switch.competitive.board.bar] switch.competitive.key $(share)

