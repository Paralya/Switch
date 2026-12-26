
#> switch:welcome/choice/ready
#
# @executed	positioned ~ 97 ~
#
# @within	switch:welcome/choice/tick [ positioned ~ 97 ~ ]
#

function switch:welcome/remove_effects
posteffect add @s switch:welcome/closed
attribute @s movement_speed base reset
kill @e[tag=switch.welcome.place,distance=..2]
summon item_display ~ ~0.6 ~ {Tags:["global.ignore.kill","switch.welcome.place","switch.welcome.seat"]}
summon interaction ~ ~1.1700000000000002 ~ {Tags:["global.ignore.kill","switch.welcome.place","switch.welcome.hitbox"],width:0.9f,height:0.9f}
summon item_display ~ ~1.62 ~ {Tags:["global.ignore.kill","switch.welcome.place","switch.welcome.cube"],item:{id:"stone",count:1,components:{item_model:"switch:welcome/cube",custom_model_data:{floats:[0f]}}},view_range:0.002f,brightness:{sky:15,block:15},transformation:{scale:[0f,0f,0f],left_rotation:[0.0000f,0.0000f,0.0000f,1.0000f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}
ride @s mount @e[type=item_display,tag=switch.welcome.seat,distance=..2,limit=1]

