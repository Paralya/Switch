
#> switch:competitive/stalls/players/build
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/crowd
#

kill @e[tag=switch.competitive.stall.player]
execute store result score #cards switch.competitive if data storage switch:competitive members[]
execute if score #cards switch.competitive matches 1..12 run summon block_display 21.500 104.070 -1992.840 {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.player"],Rotation:[180f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,block_state:"minecraft:dark_oak_planks",transformation:{translation:[-2.77f,-1.21f,-0.06f],scale:[5.54f,2.42f,0.06f],left_rotation:[-0f,-0f,-0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #cards switch.competitive matches 13..24 run summon block_display 21.500 104.250 -1992.840 {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.player"],Rotation:[180f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,block_state:"minecraft:dark_oak_planks",transformation:{translation:[-3.03f,-1.39f,-0.06f],scale:[6.06f,2.78f,0.06f],left_rotation:[-0f,-0f,-0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #cards switch.competitive matches 25.. run summon block_display 21.500 104.250 -1992.840 {Tags:["global.ignore.kill","switch.competitive.stall","switch.competitive.stall.player"],Rotation:[180f,0f],brightness:{sky:15,block:15},view_range:3f,teleport_duration:2,block_state:"minecraft:dark_oak_planks",transformation:{translation:[-3.07f,-1.39f,-0.06f],scale:[6.14f,2.78f,0.06f],left_rotation:[-0f,-0f,-0f,1f],right_rotation:[0f,0f,0f,1f]}}
data modify storage switch:competitive temp.places set from storage switch:competitive places.players_48
execute if score #cards switch.competitive matches ..24 run data modify storage switch:competitive temp.places set from storage switch:competitive places.players_24
execute if score #cards switch.competitive matches ..12 run data modify storage switch:competitive temp.places set from storage switch:competitive places.players_12
data modify storage switch:competitive temp.left set from storage switch:competitive members
execute if data storage switch:competitive temp.left[0] run function switch:competitive/stalls/players/next

