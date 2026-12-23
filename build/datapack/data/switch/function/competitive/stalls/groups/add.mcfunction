
#> switch:competitive/stalls/groups/add
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/groups/next with storage switch:competitive temp.card
#
# @args		plate (unknown)
#			corner (unknown)
#			scale (unknown)
#			flag (unknown)
#			item (unknown)
#			size (unknown)
#			name (unknown)
#			words (unknown)
#			color (unknown)
#			letters (unknown)
#

$summon block_display $(plate) {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.group"],Rotation:[0f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,block_state:"minecraft:black_concrete",transformation:{translation:$(corner),scale:$(scale),left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$summon item_display $(flag) {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.group"],Rotation:[0f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,item:$(item),item_display:"fixed",transformation:{translation:[0f,0f,0f],scale:[$(size)f,$(size)f,$(size)f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$summon text_display $(name) {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.group"],Rotation:[0f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,line_width:2000,background:0,shadow:true,text:{text:"$(words)",color:"$(color)",bold:true},transformation:{translation:[0f,0f,0f],scale:[$(letters)f,$(letters)f,$(letters)f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

