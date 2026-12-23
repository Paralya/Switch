
#> switch:competitive/ceremony/stage/build_tiers_2
#
# @executed	positioned 4.5 103 -2031.5
#
# @within	switch:competitive/ceremony/stage/build_2
#

summon block_display ~-1 ~0.30000000000000004 ~-1 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~-1 ~0.30000000000000004 ~0 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~0 ~0.30000000000000004 ~-1 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~0 ~0.30000000000000004 ~0 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~1 ~0.30000000000000004 ~-1 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~1 ~0.30000000000000004 ~0 {Tags:["switch.finale","switch.finale.cap","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"blue_ice",transformation:{translation:[-0.5f,-0.5f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if data storage switch:competitive podium[2].members[0] positioned ~-0.6 ~0.8 ~0 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[0]
execute if data storage switch:competitive podium[2].members[1] positioned ~0.6 ~0.8 ~0 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[1]
execute if data storage switch:competitive podium[2].members[2] positioned ~0 ~0 ~0.9 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[2]
execute if data storage switch:competitive podium[2].members[3] positioned ~-1.2 ~0 ~0.9 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[3]
execute if data storage switch:competitive podium[2].members[4] positioned ~1.2 ~0 ~0.9 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[4]
execute if data storage switch:competitive podium[2].members[5] positioned ~0 ~0.8 ~-0.9 run function switch:competitive/ceremony/stage/stand_2 with storage switch:competitive podium[2].members[5]

