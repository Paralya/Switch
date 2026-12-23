
#> switch:competitive/stalls/players/add
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/players/next with storage switch:competitive temp.card
#
# @args		paper (unknown)
#			wanted (unknown)
#			blank (unknown)
#			name (unknown)
#			size (unknown)
#			turn (unknown)
#			face (unknown)
#			head (unknown)
#

$summon text_display $(paper) {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.player"],Rotation:[180f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,line_width:2000,background:-1454182,text:["\n",{text:"$(wanted)",color:"#8E1F14",bold:true},"$(blank)\n",{text:"$(name)\n ",color:"#2A1A0C",bold:true}],transformation:{translation:[0f,0f,0f],scale:[$(size)f,$(size)f,$(size)f],$(turn)}}
$summon text_display $(face) {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.player"],Rotation:[180f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,background:0,text:{object:"player",player:{name:"$(name)"}},transformation:{translation:[0f,0f,0f],scale:[$(head)f,$(head)f,$(head)f],$(turn)}}

