
#> switch:competitive/reveal/rows/draw
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/start [ in switch:competitive ]
#

summon text_display 0.5 114.55 -35.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f],right_rotation:[0f,0f,0f,1f]},text:{"text": "RÉSULTAT DU VOTE", "color": "#FFD24A", "bold": true}}
summon text_display 0.5 114.0 -35.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.row"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Partie ", "color": "#C9CDD6", "extra": [{"score": {"name": "#next_game", "objective": "switch.competitive"}, "color": "#FFE60A"}, ", points x", {"nbt": "factor", "storage": "switch:competitive", "interpret": true}]}}
scoreboard players set #pulse_1 switch.competitive 0
scoreboard players set #shown_1 switch.competitive 0
scoreboard players set #pulse_2 switch.competitive 0
scoreboard players set #shown_2 switch.competitive 0
scoreboard players set #pulse_3 switch.competitive 0
scoreboard players set #shown_3 switch.competitive 0
scoreboard players set #pulse_4 switch.competitive 0
scoreboard players set #shown_4 switch.competitive 0
scoreboard players set #pulse_5 switch.competitive 0
scoreboard players set #shown_5 switch.competitive 0
scoreboard players set #pulse_6 switch.competitive 0
scoreboard players set #shown_6 switch.competitive 0
scoreboard players set #pulse_7 switch.competitive 0
scoreboard players set #shown_7 switch.competitive 0
scoreboard players set #pulse_8 switch.competitive 0
scoreboard players set #shown_8 switch.competitive 0
execute unless data storage switch:main selections[5] run return run function switch:competitive/reveal/rows/draw_5
function switch:competitive/reveal/rows/draw_8

