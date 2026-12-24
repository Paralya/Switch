
#> switch:competitive/details/score_8
#
# @executed	positioned -8.500 112.550 -2035.9
#
# @within	switch:competitive/board/row_8 {group:$(group)}
#
# @args		group (unknown)
#

scoreboard players set #from switch.competitive 0
$function switch:competitive/details/bar_8 {group:$(group),part:"won",block:"light_blue_concrete",depth:0.010,removed:0}
$function switch:competitive/details/bar_8 {group:$(group),part:"taken",block:"lime_concrete",depth:0.012,removed:0}
$function switch:competitive/details/bar_8 {group:$(group),part:"purchased",block:"orange_concrete",depth:0.014,removed:0}
$function switch:competitive/details/bar_8 {group:$(group),part:"converted",block:"yellow_concrete",depth:0.016,removed:0}
$function switch:competitive/details/bar_8 {group:$(group),part:"lost",block:"red_concrete",depth:0.018,removed:1}
summon text_display ~9.000 ~-0.425 ~0.03 {Tags:["switch.competitive.board","global.ignore.kill","switch.details.number"],alignment:"right",background:0,shadow:true,line_width:2000,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f],right_rotation:[0f,0f,0f,1f]}}
$scoreboard players set @n[type=text_display,tag=switch.details.number] switch.competitive.group $(group)
data modify storage switch:competitive temp.filler set value {text:"\n                                                                                                          "}

