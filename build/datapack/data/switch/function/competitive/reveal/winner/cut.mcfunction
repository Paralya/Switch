
#> switch:competitive/reveal/winner/cut
#
# @within	switch:competitive/reveal/winner/step_1 with storage switch:competitive temp.winner
#
# @args		index (unknown)
#

scoreboard players set #camera switch.competitive 2
kill @e[tag=switch.reveal.row]
execute in switch:competitive run summon block_display -9.0 105.0 -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.side_0"],block_state:"gold_block",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0.35f,0.3f]}}
execute in switch:competitive run summon block_display -9.0 115.65 -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.side_1"],block_state:"gold_block",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0.35f,0.3f]}}
execute in switch:competitive run summon block_display -9.0 105.0 -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.side_2"],block_state:"gold_block",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.35f,0f,0.3f]}}
execute in switch:competitive run summon block_display 9.65 105.0 -35.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.side_3"],block_state:"gold_block",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.35f,0f,0.3f]}}
execute in switch:competitive run summon text_display 0.5 112.2 -35.6 {Tags:["switch.competitive.board","global.ignore.kill"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.6f,2.6f,2.6f],right_rotation:[0f,0f,0f,1f]},text:{text:"PROCHAIN JEU",color:"#C9CDD6",bold:true}}
$execute in switch:competitive run summon text_display 0.5 109.4 -35.6 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.winner"],background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f],right_rotation:[0f,0f,0f,1f]},text:["",{nbt:"selections[$(index)].display_name_fr",storage:"switch:main",interpret:true,bold:true}]}
execute in switch:competitive run particle flash{color:-11190} 0.5 110.5 -34.6 3 1.5 0 0 4 force
execute in switch:competitive run particle totem_of_undying 0.5 110.5 -35.1 5 1.5 0.3 0.5 160 force
$execute as @a[tag=!detached] run function switch:competitive/reveal/winner/say {index:$(index)}
execute as @a[tag=!detached] at @s run playsound minecraft:ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
execute as @a[tag=!detached] at @s run playsound minecraft:entity.generic.explode ambient @s ~ ~ ~ 0.4 1.4

