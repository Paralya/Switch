
#> switch:competitive/reveal/winner/open
#
# @within	switch:competitive/reveal/winner/step_18 with storage switch:competitive temp.winner
#
# @args		index (unknown)
#

kill @e[tag=switch.reveal.row]
kill @e[tag=switch.reveal.title]
execute in switch:game run summon block_display 0.5 110.5 -2035.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.board"],brightness:{sky:15,block:15},block_state:"black_concrete",transformation:{translation:[-9.15f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[18.3f,0f,0.26f]}}
execute if score #sign_lang switch.competitive matches 0 run execute in switch:game run summon text_display 0.5 112.5 -2035.55 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.next"],brightness:{sky:15,block:15},background:0,shadow:true,line_width:2000,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:{"text": "PROCHAIN JEU", "color": "#C9CDD6", "bold": true}}
execute if score #sign_lang switch.competitive matches 1 run execute in switch:game run summon text_display 0.5 112.5 -2035.55 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.next"],brightness:{sky:15,block:15},background:0,shadow:true,line_width:2000,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:{"text": "NEXT GAME", "color": "#C9CDD6", "bold": true}}
$execute if score #sign_lang switch.competitive matches 0 run execute in switch:game run summon text_display 0.5 110.0 -2035.55 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.winner"],brightness:{sky:15,block:15},background:0,shadow:true,line_width:2000,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:["",{nbt:"selections[$(index)].display_name_fr",storage:"switch:main",interpret:true,bold:true}]}
$execute if score #sign_lang switch.competitive matches 1 run execute in switch:game run summon text_display 0.5 110.0 -2035.55 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.winner"],brightness:{sky:15,block:15},background:0,shadow:true,line_width:2000,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},text:["",{nbt:"selections[$(index)].display_name_en",storage:"switch:main",interpret:true,bold:true}]}
$execute if score #sign_lang switch.competitive matches 0 run execute store result score #letters switch.competitive run data get storage switch:main selections[$(index)].display_name_fr.text
$execute if score #sign_lang switch.competitive matches 1 run execute store result score #letters switch.competitive run data get storage switch:main selections[$(index)].display_name_en.text
execute in switch:game run particle flash{color:-11190} 0.5 110.5 -2034.6 3 1.5 0 0 4 force
execute in switch:game run particle totem_of_undying 0.5 110.5 -2035.1 5 1.5 0.3 0.5 160 force
$execute as @a[tag=!detached] run function switch:competitive/reveal/winner/say {index:$(index)}
execute as @a[tag=!detached] at @s run playsound minecraft:ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
execute as @a[tag=!detached] at @s run playsound switch:explosion ambient @s ~ ~ ~ 0.4 1.4

