
#> switch:competitive/auction/opening/show_1
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_12
#

summon item_display -36.5 104 -1994.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.lot","switch.auction.lot_1"],billboard:"vertical",teleport_duration:2,brightness:{sky:15,block:15},view_range:4f,glow_color_override:9236540,item:{id:"minecraft:green_bundle"},item_display:"gui",transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run summon text_display -33.528 105.35 -1996.151 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_1"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Vol", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display -33.528 105.35 -1996.151 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_1"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Theft", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
particle trail{color:9236540,target:[-34.489, 104, -1995.617],duration:12} -36.5 104 -1994.5 0.8 1.5 0.8 0 30 force

