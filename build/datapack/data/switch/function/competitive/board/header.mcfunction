
#> switch:competitive/board/header
#
# @executed	in switch:competitive
#
# @within	switch:competitive/board/build [ in switch:competitive ]
#

summon text_display 0.5 114.55 -35.9 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:800,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f],right_rotation:[0f,0f,0f,1f]},text:{"text": "SESSION COMPÉTITIVE", "color": "#FFD24A", "bold": true}}
execute if score #state switch.competitive matches 1 run summon text_display 0.5 113.95 -35.9 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:800,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Formez vos groupes", "color": "#C9CDD6"}}
execute if score #state switch.competitive matches 2 run summon text_display 0.5 113.95 -35.9 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:800,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],right_rotation:[0f,0f,0f,1f]},text:["", {"text": "Temps restant : ", "color": "#C9CDD6"}, {"score": {"name": "#hours", "objective": "switch.competitive"}, "color": "#FFE60A"}, " h ", {"score": {"name": "#minutes", "objective": "switch.competitive"}, "color": "#FFE60A"}, " min"]}
execute if score #state switch.competitive matches 3 run summon text_display 0.5 113.95 -35.9 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:800,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Classement final", "color": "#C9CDD6"}}
execute if score #state switch.competitive matches 2 if score #hidden switch.competitive matches 1 run summon text_display 0.5 110 -35.9 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:800,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Classement caché jusqu'à la fin", "color": "#8FC7E8"}}

