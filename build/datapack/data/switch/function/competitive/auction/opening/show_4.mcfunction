
#> switch:competitive/auction/opening/show_4
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_65
#

summon item_display -32.5 104 -2008.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.lot","switch.auction.lot_4"],billboard:"vertical",teleport_duration:2,brightness:{sky:15,block:15},view_range:4f,glow_color_override:16731486,item:{id:"minecraft:tnt"},item_display:"gui",transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run summon text_display -30.849 105.35 -2005.528 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_4"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Coup d'État", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run summon text_display -30.849 105.35 -2005.528 {Tags:["switch.auction","global.ignore.kill","switch.auction.label","switch.auction.label_4"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,shadow:true,text:{"text": "Coup d'État", "bold": true},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
particle trail{color:16731486,target:[-31.383, 104, -2006.489],duration:12} -32.5 104 -2008.5 0.8 1.5 0.8 0 30 force

