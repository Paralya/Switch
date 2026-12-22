
#> switch:competitive/board/row_16
#
# @executed	positioned -8.500 112.550 -35.9
#
# @within	switch:competitive/board/draw_16 with storage switch:competitive temp.rows[0] [ positioned -8.500 112.550 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[1] [ positioned -8.500 111.520 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[2] [ positioned -8.500 110.490 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[3] [ positioned -8.500 109.460 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[4] [ positioned -8.500 108.430 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[5] [ positioned -8.500 107.400 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[6] [ positioned -8.500 106.370 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[7] [ positioned -8.500 105.340 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[8] [ positioned 0.750 112.550 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[9] [ positioned 0.750 111.520 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[10] [ positioned 0.750 110.490 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[11] [ positioned 0.750 109.460 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[12] [ positioned 0.750 108.430 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[13] [ positioned 0.750 107.400 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[14] [ positioned 0.750 106.370 -35.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[15] [ positioned 0.750 105.340 -35.9 ]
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
execute if data storage switch:competitive temp.members[0] run data modify storage switch:competitive temp merge value {"scale": "1.400", "spaces": "                                                               ", "indent": "    ", "drop": "-0.350"}
execute if data storage switch:competitive temp.members[1] run data modify storage switch:competitive temp merge value {"scale": "1.292", "spaces": "                                                                    ", "indent": "    ", "drop": "-0.312"}
execute if data storage switch:competitive temp.members[2] run data modify storage switch:competitive temp merge value {"scale": "0.955", "spaces": "                                                                                            ", "indent": "     ", "drop": "-0.194"}
execute if data storage switch:competitive temp.members[3] run data modify storage switch:competitive temp merge value {"scale": "0.757", "spaces": "                                                                                                                    ", "indent": "       ", "drop": "-0.125"}
execute if data storage switch:competitive temp.members[4] run data modify storage switch:competitive temp merge value {"scale": "0.627", "spaces": "                                                                                                                                           ", "indent": "        ", "drop": "-0.080"}
execute if data storage switch:competitive temp.members[5] run data modify storage switch:competitive temp merge value {"scale": "0.536", "spaces": "                                                                                                                                                                   ", "indent": "          ", "drop": "-0.047"}
function switch:competitive/board/add_name with storage switch:competitive temp.members[0]
function switch:competitive/board/names_16 with storage switch:competitive temp
$summon text_display ~4.375 ~-0.350 ~0.03 {Tags:["switch.competitive.board","global.ignore.kill"],alignment:"right",background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],right_rotation:[0f,0f,0f,1f]},text:["",{text:"$(points) pts",color:"$(color)",bold:true},"\n                                                               "]}
$summon item_display ~0.258 ~0.103 ~0.05 {Tags:["switch.competitive.board","global.ignore.kill"],item:$(item),item_display:"fixed",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.03f,1.03f,1.03f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~ ~-0.288 ~-0.03 {Tags:["switch.competitive.board","global.ignore.kill"],block_state:"gray_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[8.750f,0.196f,0.02f]}}
$summon block_display ~ ~-0.288 ~0 {Tags:["switch.competitive.board","global.ignore.kill","switch.competitive.board.bar"],block_state:"$(bar)",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.01f,0.196f,0.02f]}}
$scoreboard players set @n[type=block_display,tag=switch.competitive.board.bar] switch.competitive.key $(share)

