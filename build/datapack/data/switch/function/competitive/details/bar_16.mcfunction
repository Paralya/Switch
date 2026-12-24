
#> switch:competitive/details/bar_16
#
# @executed	positioned -8.500 112.550 -2035.9
#
# @within	switch:competitive/details/score_16 {group:$(group),part:"won",block:"light_blue_concrete",depth:0.010,removed:0}
#			switch:competitive/details/score_16 {group:$(group),part:"taken",block:"lime_concrete",depth:0.012,removed:0}
#			switch:competitive/details/score_16 {group:$(group),part:"purchased",block:"orange_concrete",depth:0.014,removed:0}
#			switch:competitive/details/score_16 {group:$(group),part:"converted",block:"yellow_concrete",depth:0.016,removed:0}
#			switch:competitive/details/score_16 {group:$(group),part:"lost",block:"red_concrete",depth:0.018,removed:1}
#
# @args		group (unknown)
#			part (string)
#			removed (int)
#			depth (double)
#			block (string)
#

$scoreboard players operation #length switch.competitive = #group_$(group) switch.competitive.$(part)
execute if score #length switch.competitive matches ..0 run return 0
scoreboard players set #width switch.competitive 8750
scoreboard players operation #length switch.competitive *= #width switch.competitive
scoreboard players operation #length switch.competitive /= #peak switch.competitive

# What a group lost covers the end of its bar
$scoreboard players set #removed switch.competitive $(removed)
execute if score #removed switch.competitive matches 1 run scoreboard players operation #from switch.competitive -= #length switch.competitive
$summon block_display ~ ~-0.288 ~$(depth) {Tags:["switch.competitive.board","global.ignore.kill","switch.details.$(part)","switch.details.new"],block_state:"$(block)",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.001f,0.196f,0.02f]}}
execute as @n[type=block_display,tag=switch.details.new] run function switch:competitive/details/place_bar
scoreboard players operation #from switch.competitive += #length switch.competitive

