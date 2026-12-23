
#> switch:competitive/reveal/rows/draw
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/start [ in switch:game ]
#

execute if score #sign_lang switch.competitive matches 0 run summon text_display 0.5 114.55 -2035.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.title"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f],right_rotation:[0f,0f,0f,1f]},text:{"text": "RÉSULTAT DU VOTE", "color": "#FFD24A", "bold": true}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display 0.5 114.55 -2035.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.title"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f],right_rotation:[0f,0f,0f,1f]},text:{"text": "RESULT OF THE VOTE", "color": "#FFD24A", "bold": true}}
execute if score #sign_lang switch.competitive matches 0 run summon text_display 0.5 114.0 -2035.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.title"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Partie ", "color": "#C9CDD6", "extra": [{"score": {"name": "#next_game", "objective": "switch.competitive"}, "color": "#FFE60A"}, ", points x", {"nbt": "factor", "storage": "switch:competitive", "interpret": true}]}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display 0.5 114.0 -2035.9 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.title"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},text:{"text": "Game ", "color": "#C9CDD6", "extra": [{"score": {"name": "#next_game", "objective": "switch.competitive"}, "color": "#FFE60A"}, ", points x", {"nbt": "factor", "storage": "switch:competitive", "interpret": true}]}}
scoreboard players set #pulse_1 switch.competitive 0
scoreboard players set #shown_1 switch.competitive 0
scoreboard players set #place_1 switch.competitive 0
scoreboard players set #to_place_1 switch.competitive 0
scoreboard players set #v_place_1 switch.competitive 0
scoreboard players set #bar_1 switch.competitive 0
scoreboard players set #to_bar_1 switch.competitive 0
scoreboard players set #v_bar_1 switch.competitive 0
scoreboard players set #open_1 switch.competitive 0
scoreboard players set #to_open_1 switch.competitive 0
scoreboard players set #v_open_1 switch.competitive 0
scoreboard players set #pulse_2 switch.competitive 0
scoreboard players set #shown_2 switch.competitive 0
scoreboard players set #place_2 switch.competitive 0
scoreboard players set #to_place_2 switch.competitive 0
scoreboard players set #v_place_2 switch.competitive 0
scoreboard players set #bar_2 switch.competitive 0
scoreboard players set #to_bar_2 switch.competitive 0
scoreboard players set #v_bar_2 switch.competitive 0
scoreboard players set #open_2 switch.competitive 0
scoreboard players set #to_open_2 switch.competitive 0
scoreboard players set #v_open_2 switch.competitive 0
scoreboard players set #pulse_3 switch.competitive 0
scoreboard players set #shown_3 switch.competitive 0
scoreboard players set #place_3 switch.competitive 0
scoreboard players set #to_place_3 switch.competitive 0
scoreboard players set #v_place_3 switch.competitive 0
scoreboard players set #bar_3 switch.competitive 0
scoreboard players set #to_bar_3 switch.competitive 0
scoreboard players set #v_bar_3 switch.competitive 0
scoreboard players set #open_3 switch.competitive 0
scoreboard players set #to_open_3 switch.competitive 0
scoreboard players set #v_open_3 switch.competitive 0
scoreboard players set #pulse_4 switch.competitive 0
scoreboard players set #shown_4 switch.competitive 0
scoreboard players set #place_4 switch.competitive 0
scoreboard players set #to_place_4 switch.competitive 0
scoreboard players set #v_place_4 switch.competitive 0
scoreboard players set #bar_4 switch.competitive 0
scoreboard players set #to_bar_4 switch.competitive 0
scoreboard players set #v_bar_4 switch.competitive 0
scoreboard players set #open_4 switch.competitive 0
scoreboard players set #to_open_4 switch.competitive 0
scoreboard players set #v_open_4 switch.competitive 0
scoreboard players set #pulse_5 switch.competitive 0
scoreboard players set #shown_5 switch.competitive 0
scoreboard players set #place_5 switch.competitive 0
scoreboard players set #to_place_5 switch.competitive 0
scoreboard players set #v_place_5 switch.competitive 0
scoreboard players set #bar_5 switch.competitive 0
scoreboard players set #to_bar_5 switch.competitive 0
scoreboard players set #v_bar_5 switch.competitive 0
scoreboard players set #open_5 switch.competitive 0
scoreboard players set #to_open_5 switch.competitive 0
scoreboard players set #v_open_5 switch.competitive 0
scoreboard players set #pulse_6 switch.competitive 0
scoreboard players set #shown_6 switch.competitive 0
scoreboard players set #place_6 switch.competitive 0
scoreboard players set #to_place_6 switch.competitive 0
scoreboard players set #v_place_6 switch.competitive 0
scoreboard players set #bar_6 switch.competitive 0
scoreboard players set #to_bar_6 switch.competitive 0
scoreboard players set #v_bar_6 switch.competitive 0
scoreboard players set #open_6 switch.competitive 0
scoreboard players set #to_open_6 switch.competitive 0
scoreboard players set #v_open_6 switch.competitive 0
scoreboard players set #pulse_7 switch.competitive 0
scoreboard players set #shown_7 switch.competitive 0
scoreboard players set #place_7 switch.competitive 0
scoreboard players set #to_place_7 switch.competitive 0
scoreboard players set #v_place_7 switch.competitive 0
scoreboard players set #bar_7 switch.competitive 0
scoreboard players set #to_bar_7 switch.competitive 0
scoreboard players set #v_bar_7 switch.competitive 0
scoreboard players set #open_7 switch.competitive 0
scoreboard players set #to_open_7 switch.competitive 0
scoreboard players set #v_open_7 switch.competitive 0
scoreboard players set #pulse_8 switch.competitive 0
scoreboard players set #shown_8 switch.competitive 0
scoreboard players set #place_8 switch.competitive 0
scoreboard players set #to_place_8 switch.competitive 0
scoreboard players set #v_place_8 switch.competitive 0
scoreboard players set #bar_8 switch.competitive 0
scoreboard players set #to_bar_8 switch.competitive 0
scoreboard players set #v_bar_8 switch.competitive 0
scoreboard players set #open_8 switch.competitive 0
scoreboard players set #to_open_8 switch.competitive 0
scoreboard players set #v_open_8 switch.competitive 0
execute unless data storage switch:main selections[5] run return run function switch:competitive/reveal/rows/draw_5
function switch:competitive/reveal/rows/draw_8

