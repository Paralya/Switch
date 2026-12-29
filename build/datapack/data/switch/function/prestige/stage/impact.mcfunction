
#> switch:prestige/stage/impact
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_487 with storage switch:prestige ceremony [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#
# @args		rank (unknown)
#

function switch:prestige/stage/line_up
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run function switch:prestige/stage/rise

$summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.badge"],Rotation:[150f,24f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:prestige/badge_$(rank)"}},transformation:{translation:[0f,0f,0f],scale:[0.1f,0.1f,0.1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[0f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[30f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[60f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[90f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[120f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[150f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[180f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[210f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[240f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[270f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[300f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon item_display ~ ~4.4 ~ {Tags:["switch.prestige.stage","switch.prestige.gem"],Rotation:[330f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"switch:sapphire"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set #badge_spin switch.data 57

