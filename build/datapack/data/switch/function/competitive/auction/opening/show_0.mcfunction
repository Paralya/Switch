
#> switch:competitive/auction/opening/show_0
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_4
#

summon item_display -32.5 104 -1990.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.lot","switch.auction.lot_0"],billboard:"vertical",teleport_duration:2,brightness:{sky:15,block:15},view_range:4f,glow_color_override:16049080,item:{id:"minecraft:paper",components:{"minecraft:item_model":"switch:immunity_necklace"}},item_display:"gui",transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run summon text_display -30.849 105.35 -1993.472 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_0"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Collier d'immunité", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display -30.849 105.35 -1993.472 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_0"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Immunity necklace", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
particle trail{color:16049080,target:[-31.383, 104, -1992.511],duration:12} -32.5 104 -1990.5 0.8 1.5 0.8 0 30 force

