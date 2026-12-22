
#> switch:prestige/stage/impact
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_68 with storage switch:prestige ceremony [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#
# @args		block (unknown)
#			rank (unknown)
#

tp @e[type=mannequin,limit=1,tag=switch.prestige.body,distance=..48] ~ ~ ~ 180 -30
attribute @e[type=mannequin,limit=1,tag=switch.prestige.body,distance=..48] scale base set 1.3
$summon block_display ~ ~ ~ {Tags:["switch.prestige.stage"],view_range:8f,brightness:{sky:15,block:15},block_state:{Name:"$(block)"},transformation:{translation:[-0.75f,-1.5f,-0.75f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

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

particle item{item:{id:"stone",components:{"minecraft:item_model":"switch:sapphire"}}} ~ ~1.2 ~ 0.2 0.4 0.2 0.45 260 force @a[tag=switch.prestige.seated]
particle end_rod ~ ~1.2 ~ 0.3 0.5 0.3 0.35 160 force @a[tag=switch.prestige.seated]

