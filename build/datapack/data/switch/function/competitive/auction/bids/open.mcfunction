
#> switch:competitive/auction/bids/open
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_149
#

scoreboard players set #auction switch.competitive 2
scoreboard players set #bid switch.competitive 4
scoreboard players set #bidder switch.competitive 0
scoreboard players set #bid_time switch.competitive 400
scoreboard players set #late switch.competitive 160
scoreboard players set #pulse switch.competitive 0
scoreboard players set @a switch.competitive.hold 0
scoreboard players set @a switch.competitive.note 0

execute if score #sign_lang switch.competitive matches 0 run execute if score #lot switch.competitive matches 0 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Collier d'immunité", "color": "#F4E3B8", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run execute if score #lot switch.competitive matches 0 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Immunity necklace", "color": "#F4E3B8", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run execute if score #lot switch.competitive matches 1 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Vol", "color": "#8CF03C", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run execute if score #lot switch.competitive matches 1 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Theft", "color": "#8CF03C", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run execute if score #lot switch.competitive matches 2 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Malédiction", "color": "#B56BFF", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run execute if score #lot switch.competitive matches 2 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Curse", "color": "#B56BFF", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run execute if score #lot switch.competitive matches 3 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Bénédiction", "color": "#FFE04A", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run execute if score #lot switch.competitive matches 3 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Blessing", "color": "#FFE04A", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 0 run execute if score #lot switch.competitive matches 4 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Coup d'État", "color": "#FF4D5E", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sign_lang switch.competitive matches 1 run execute if score #lot switch.competitive matches 4 in switch:game run summon text_display -27.5 104.31 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.name"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:{"text": "Coup d'État", "color": "#FF4D5E", "bold": true},transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute in switch:game run summon text_display -27.5 103.81 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.effect"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:"",transformation:{translation:[0f,0f,0f],scale:[1.25f,1.25f,1.25f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute in switch:game run summon text_display -27.5 103.17 -1999.5 {Tags:["switch.auction","global.ignore.kill","switch.auction.sign","switch.auction.price"],billboard:"vertical",brightness:{sky:15,block:15},view_range:4f,background:0,shadow:true,line_width:2000,text:"",transformation:{translation:[0f,0f,0f],scale:[2.1f,2.1f,2.1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
function switch:competitive/auction/bids/show_effect
bossbar add switch:auction/fr ""
bossbar set switch:auction/fr max 400
bossbar set switch:auction/fr players @a[tag=!detached,scores={switch.lang=0}]
bossbar add switch:auction/en ""
bossbar set switch:auction/en max 400
bossbar set switch:auction/en players @a[tag=!detached,scores={switch.lang=1}]
execute if score #lot switch.competitive matches 0 run bossbar set switch:auction/fr color white
execute if score #lot switch.competitive matches 0 run bossbar set switch:auction/en color white
execute if score #lot switch.competitive matches 1 run bossbar set switch:auction/fr color green
execute if score #lot switch.competitive matches 1 run bossbar set switch:auction/en color green
execute if score #lot switch.competitive matches 2 run bossbar set switch:auction/fr color purple
execute if score #lot switch.competitive matches 2 run bossbar set switch:auction/en color purple
execute if score #lot switch.competitive matches 3 run bossbar set switch:auction/fr color yellow
execute if score #lot switch.competitive matches 3 run bossbar set switch:auction/en color yellow
execute if score #lot switch.competitive matches 4 run bossbar set switch:auction/fr color red
execute if score #lot switch.competitive matches 4 run bossbar set switch:auction/en color red

function switch:competitive/auction/circle/gather
execute as @a[tag=!detached] run function switch:competitive/auction/bids/give
function switch:competitive/auction/bids/show
execute as @a[tag=!detached] at @s run playsound item.goat_horn.sound.1 ambient @s ~ ~ ~ 0.6 1.2

