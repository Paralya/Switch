
#> switch:competitive/reveal/rows/draw_row_8
#
# @executed	positioned -8.5 112.850 -35.6
#
# @within	switch:competitive/reveal/rows/draw_8 {slot:1,index:0} [ positioned -8.5 112.850 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:2,index:1} [ positioned -8.5 111.870 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:3,index:2} [ positioned -8.5 110.890 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:4,index:3} [ positioned -8.5 109.910 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:5,index:4} [ positioned -8.5 108.930 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:6,index:5} [ positioned -8.5 107.950 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:7,index:6} [ positioned -8.5 106.970 -35.6 ]
#			switch:competitive/reveal/rows/draw_8 {slot:8,index:7} [ positioned -8.5 105.990 -35.6 ]
#
# @args		slot (int)
#			index (int)
#

$scoreboard players set #row_$(slot) switch.competitive $(index)
$summon block_display ~ ~ -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.back","switch.reveal.back_$(slot)"],teleport_duration:8,block_state:"gray_concrete",brightness:{sky:7,block:7},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[18.0f,0f,0.1f]}}
$summon block_display ~ ~ -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.bar","switch.reveal.bar_$(slot)"],teleport_duration:8,block_state:"light_blue_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0.22f]}}
$summon text_display ~9.25 ~-0.666 ~ {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.name","switch.reveal.name_$(slot)"],alignment:"left",teleport_duration:8,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:["",{nbt:"selections[$(index)].display_name_fr",storage:"switch:main",interpret:true,color:"white"},"\n",{nbt:"filler",storage:"switch:competitive",interpret:true}]}
$summon text_display ~15.25 ~-0.225 ~0.02 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.number","switch.reveal.number_$(slot)"],teleport_duration:8,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:{text:"0",bold:true}}
$summon text_display ~17.05 ~-0.225 ~0.02 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.badge","switch.reveal.badge_$(slot)"],teleport_duration:8,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:""}

