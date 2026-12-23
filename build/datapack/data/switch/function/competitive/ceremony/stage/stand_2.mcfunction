
#> switch:competitive/ceremony/stage/stand_2
#
# @executed	positioned 4.5 103 -2031.5
#
# @within	switch:competitive/ceremony/stage/build_2 with storage switch:competitive podium[2].members[0]
#			switch:competitive/ceremony/stage/build_2 with storage switch:competitive podium[2].members[0] [ positioned ~-0.6 ~ ~0 ]
#			switch:competitive/ceremony/stage/build_2 with storage switch:competitive podium[2].members[1] [ positioned ~0.6 ~ ~0 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[0] [ positioned ~-0.6 ~0.8 ~0 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[1] [ positioned ~0.6 ~0.8 ~0 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[2] [ positioned ~0 ~0 ~0.9 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[3] [ positioned ~-1.2 ~0 ~0.9 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[4] [ positioned ~1.2 ~0 ~0.9 ]
#			switch:competitive/ceremony/stage/build_tiers_2 with storage switch:competitive podium[2].members[5] [ positioned ~0 ~0.8 ~-0.9 ]
#
# @args		name (unknown)
#

$summon mannequin ~ ~ ~ {Tags:["switch.finale","switch.finale.body","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],profile:{name:"$(name)"},hide_description:true,immovable:true,NoGravity:true,Invulnerable:true,Silent:true,Rotation:[0f,0f]}
summon block_display ~ ~0.5 ~ {Tags:["switch.finale","switch.finale.ice","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"packed_ice",transformation:{translation:[-0.52f,-0.52f,-0.52f],scale:[1.04f,1.04f,1.04f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon block_display ~ ~1.5 ~ {Tags:["switch.finale","switch.finale.ice","global.ignore.kill","switch.finale.column_2","switch.finale.climbing"],teleport_duration:2,brightness:{sky:15,block:15},view_range:8f,block_state:"packed_ice",transformation:{translation:[-0.51f,-0.51f,-0.51f],scale:[1.02f,1.02f,1.02f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

