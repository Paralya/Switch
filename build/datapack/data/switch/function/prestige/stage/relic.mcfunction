
#> switch:prestige/stage/relic
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/set_down with storage switch:prestige relic
#
# @args		height (double)
#			yaw (double)
#			icon (string)
#

$summon item_display ~ ~$(height) ~ {Tags:["switch.prestige.stage","switch.prestige.relic"],Rotation:[$(yaw)f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"$(icon)"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

