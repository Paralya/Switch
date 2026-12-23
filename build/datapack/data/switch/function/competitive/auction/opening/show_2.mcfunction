
#> switch:competitive/auction/opening/show_2
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_29
#

summon item_display -37.5 104 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.lot","switch.auction.lot_2"],billboard:"vertical",teleport_duration:2,brightness:{sky:15,block:15},view_range:4f,glow_color_override:11889663,item:{id:"minecraft:ominous_bottle"},item_display:"gui",transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run summon text_display -34.1 105.35 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_2"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Malédiction", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display -34.1 105.35 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_2"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Curse", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
particle trail{color:11889663,target:[-35.2, 104, -1999.5],duration:12} -37.5 104 -1999.5 0.8 1.5 0.8 0 30 force

