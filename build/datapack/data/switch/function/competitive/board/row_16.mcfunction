
#> switch:competitive/board/row_16
#
# @executed	positioned -8.500 112.550 -2035.9
#
# @within	switch:competitive/board/draw_16 with storage switch:competitive temp.rows[0] [ positioned -8.500 112.550 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[1] [ positioned -8.500 111.520 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[2] [ positioned -8.500 110.490 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[3] [ positioned -8.500 109.460 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[4] [ positioned -8.500 108.430 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[5] [ positioned -8.500 107.400 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[6] [ positioned -8.500 106.370 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[7] [ positioned -8.500 105.340 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[8] [ positioned 0.750 112.550 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[9] [ positioned 0.750 111.520 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[10] [ positioned 0.750 110.490 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[11] [ positioned 0.750 109.460 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[12] [ positioned 0.750 108.430 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[13] [ positioned 0.750 107.400 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[14] [ positioned 0.750 106.370 -2035.9 ]
#			switch:competitive/board/draw_16 with storage switch:competitive temp.rows[15] [ positioned 0.750 105.340 -2035.9 ]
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
execute if score #cells switch.competitive matches 1 run data modify storage switch:competitive temp merge value {"scale": "1.400", "spaces": "                                                               ", "indent": "    ", "drop": "-0.350"}
execute if score #cells switch.competitive matches 2 run data modify storage switch:competitive temp merge value {"scale": "1.305", "spaces": "                                                                   ", "indent": "    ", "drop": "-0.317"}
execute if score #cells switch.competitive matches 3 run data modify storage switch:competitive temp merge value {"scale": "0.964", "spaces": "                                                                                           ", "indent": "     ", "drop": "-0.198"}
execute if score #cells switch.competitive matches 4 run data modify storage switch:competitive temp merge value {"scale": "0.765", "spaces": "                                                                                                                  ", "indent": "      ", "drop": "-0.128"}
execute if score #cells switch.competitive matches 5 run data modify storage switch:competitive temp merge value {"scale": "0.634", "spaces": "                                                                                                                                          ", "indent": "       ", "drop": "-0.082"}
execute if score #cells switch.competitive matches 6 run data modify storage switch:competitive temp merge value {"scale": "0.541", "spaces": "                                                                                                                                                                  ", "indent": "        ", "drop": "-0.049"}
execute if score #cells switch.competitive matches 7 run data modify storage switch:competitive temp merge value {"scale": "0.472", "spaces": "                                                                                                                                                                                         ", "indent": "          ", "drop": "-0.025"}
function switch:competitive/board/add_name with storage switch:competitive temp.members[0]
function switch:competitive/board/names_16 with storage switch:competitive temp
$summon item_display ~0.216 ~0.268 ~0.05 {Tags:["switch.competitive.board","global.ignore.kill"],item:$(item),item_display:"fixed",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.618f,0.618f,0.618f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~ ~-0.288 ~-0.03 {Tags:["switch.competitive.board","global.ignore.kill"],block_state:"gray_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[8.750f,0.196f,0.02f]}}

# At the end, the points and the bar show where the points come from
$execute if score #state switch.competitive matches 3 run return run function switch:competitive/details/score_16 {group:$(group)}
$summon text_display ~4.375 ~-0.350 ~0.03 {Tags:["switch.competitive.board","global.ignore.kill"],alignment:"right",background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],right_rotation:[0f,0f,0f,1f]},text:["",$(marks),{text:"$(points) pts",color:"$(color)",bold:true},"\n                                                               "]}
$summon block_display ~ ~-0.288 ~0 {Tags:["switch.competitive.board","global.ignore.kill","switch.competitive.board.bar"],block_state:"$(bar)",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.01f,0.196f,0.02f]}}
$scoreboard players set @n[type=block_display,tag=switch.competitive.board.bar] switch.competitive.key $(share)

