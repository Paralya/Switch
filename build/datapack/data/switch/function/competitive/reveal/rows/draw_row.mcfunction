
#> switch:competitive/reveal/rows/draw_row
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/rows/draw_5 {slot:1,index:0,lang:fr}
#			switch:competitive/reveal/rows/draw_5 {slot:1,index:0,lang:en}
#			switch:competitive/reveal/rows/draw_5 {slot:2,index:1,lang:fr}
#			switch:competitive/reveal/rows/draw_5 {slot:2,index:1,lang:en}
#			switch:competitive/reveal/rows/draw_5 {slot:3,index:2,lang:fr}
#			switch:competitive/reveal/rows/draw_5 {slot:3,index:2,lang:en}
#			switch:competitive/reveal/rows/draw_5 {slot:4,index:3,lang:fr}
#			switch:competitive/reveal/rows/draw_5 {slot:4,index:3,lang:en}
#			switch:competitive/reveal/rows/draw_5 {slot:5,index:4,lang:fr}
#			switch:competitive/reveal/rows/draw_5 {slot:5,index:4,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:1,index:0,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:1,index:0,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:2,index:1,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:2,index:1,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:3,index:2,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:3,index:2,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:4,index:3,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:4,index:3,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:5,index:4,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:5,index:4,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:6,index:5,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:6,index:5,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:7,index:6,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:7,index:6,lang:en}
#			switch:competitive/reveal/rows/draw_8 {slot:8,index:7,lang:fr}
#			switch:competitive/reveal/rows/draw_8 {slot:8,index:7,lang:en}
#
# @args		slot (int)
#			index (int)
#			lang (unknown)
#

$scoreboard players set #row_$(slot) switch.competitive $(index)
$summon block_display ~ ~ -2035.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.back","switch.reveal.back_$(slot)"],teleport_duration:2,block_state:"gray_concrete",brightness:{sky:7,block:7},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
$summon block_display ~ ~ -2035.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.bar","switch.reveal.bar_$(slot)"],teleport_duration:2,block_state:"light_blue_concrete",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
$summon text_display ~9.25 ~ ~ {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.name","switch.reveal.name_$(slot)"],alignment:"left",teleport_duration:2,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:["",{nbt:"selections[$(index)].display_name_$(lang)",storage:"switch:main",interpret:true,color:"white"},"\n",{nbt:"filler",storage:"switch:competitive",interpret:true}]}
$summon text_display ~15.25 ~ ~0.02 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.number","switch.reveal.number_$(slot)"],teleport_duration:2,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:{text:"0",bold:true}}
$summon text_display ~17.05 ~ ~0.02 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row","switch.reveal.row_$(slot)","switch.reveal.badge","switch.reveal.badge_$(slot)"],teleport_duration:2,background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:""}

