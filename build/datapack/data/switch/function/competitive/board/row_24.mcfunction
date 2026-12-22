
#> switch:competitive/board/row_24
#
# @executed	positioned -8.500 112.550 -35.9
#
# @within	switch:competitive/board/draw_24 with storage switch:competitive temp.rows[0] [ positioned -8.500 112.550 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[1] [ positioned -8.500 111.910 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[2] [ positioned -8.500 111.270 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[3] [ positioned -8.500 110.630 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[4] [ positioned -8.500 109.990 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[5] [ positioned -8.500 109.350 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[6] [ positioned -8.500 108.710 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[7] [ positioned -8.500 108.070 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[8] [ positioned -8.500 107.430 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[9] [ positioned -8.500 106.790 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[10] [ positioned -8.500 106.150 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[11] [ positioned -8.500 105.510 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[12] [ positioned 0.750 112.550 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[13] [ positioned 0.750 111.910 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[14] [ positioned 0.750 111.270 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[15] [ positioned 0.750 110.630 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[16] [ positioned 0.750 109.990 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[17] [ positioned 0.750 109.350 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[18] [ positioned 0.750 108.710 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[19] [ positioned 0.750 108.070 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[20] [ positioned 0.750 107.430 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[21] [ positioned 0.750 106.790 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[22] [ positioned 0.750 106.150 -35.9 ]
#			switch:competitive/board/draw_24 with storage switch:competitive temp.rows[23] [ positioned 0.750 105.510 -35.9 ]
#
# @args		place (unknown)
#			color (unknown)
#			members (unknown)
#			points (unknown)
#			item (unknown)
#			bar (unknown)
#			share (unknown)
#

$data modify storage switch:competitive temp.names set value ["",{text:"$(place)  ",color:"$(color)",bold:true}]
$data modify storage switch:competitive temp.members set value $(members)
execute if data storage switch:competitive temp.members[0] run data modify storage switch:competitive temp merge value {"scale": "1.100", "spaces": "                                                                                ", "indent": "   ", "drop": "-0.275"}
execute if data storage switch:competitive temp.members[1] run data modify storage switch:competitive temp merge value {"scale": "1.100", "spaces": "                                                                                ", "indent": "   ", "drop": "-0.275"}
execute if data storage switch:competitive temp.members[2] run data modify storage switch:competitive temp merge value {"scale": "0.977", "spaces": "                                                                                          ", "indent": "   ", "drop": "-0.232"}
execute if data storage switch:competitive temp.members[3] run data modify storage switch:competitive temp merge value {"scale": "0.775", "spaces": "                                                                                                                 ", "indent": "    ", "drop": "-0.161"}
execute if data storage switch:competitive temp.members[4] run data modify storage switch:competitive temp merge value {"scale": "0.642", "spaces": "                                                                                                                                        ", "indent": "     ", "drop": "-0.115"}
execute if data storage switch:competitive temp.members[5] run data modify storage switch:competitive temp merge value {"scale": "0.548", "spaces": "                                                                                                                                                                ", "indent": "      ", "drop": "-0.082"}
function switch:competitive/board/add_name with storage switch:competitive temp.members[0]
function switch:competitive/board/names_24 with storage switch:competitive temp
$summon text_display ~4.375 ~-0.275 ~0.03 {Tags:["switch.competitive.board","global.ignore.kill"],alignment:"right",background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.1f,1.1f,1.1f],right_rotation:[0f,0f,0f,1f]},text:["",{text:"$(points) pts",color:"$(color)",bold:true},"\n                                                                                "]}
$summon item_display ~0.160 ~0.064 ~0.05 {Tags:["switch.competitive.board","global.ignore.kill"],item:$(item),item_display:"fixed",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.64f,0.64f,0.64f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~ ~-0.179 ~-0.03 {Tags:["switch.competitive.board","global.ignore.kill"],block_state:"gray_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[8.750f,0.122f,0.02f]}}
$summon block_display ~ ~-0.179 ~0 {Tags:["switch.competitive.board","global.ignore.kill","switch.competitive.board.bar"],block_state:"$(bar)",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.01f,0.122f,0.02f]}}
$scoreboard players set @n[type=block_display,tag=switch.competitive.board.bar] switch.competitive.key $(share)

