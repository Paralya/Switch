
#> switch:welcome/journey/world/472
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/471_474
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.76,147.89,-11950.45],Rotation:[-86.22f,11.91f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.451 141.0 -11948.037 -0.84 79.304
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "crouching"
execute as 5317c4-0-0-4-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-4-0 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"water_bucket"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-0 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
tp 5317c4-0-0-4-1 10041.733 141.0 -11954.375 -49.995 2.757
execute as 5317c4-0-0-4-1 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"cake"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-1 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
tp 5317c4-0-0-4-2 10045.293 141.0 -11945.526 89.447 79.211
execute as 5317c4-0-0-4-2 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"trident"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-2 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
tp 5317c4-0-0-4-3 10058.5 143.753 -11954.5 49.557 17.031
execute as 5317c4-0-0-4-3 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"golden_apple"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-3 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
tp 5317c4-0-0-4-4 10050.529 141.0 -11955.709 179.215 78.828
execute as 5317c4-0-0-4-4 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"dead_bush"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-4 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
tp 5317c4-0-0-4-5 10055.712 141.0 -11945.486 -90.998 79.008
execute as 5317c4-0-0-4-5 at @s run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"wind_charge"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute as 5317c4-0-0-4-5 at @s run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
title @s times 4 66 6
title @s[scores={switch.welcome.language=10}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Des objets au hasard", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=10}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Pillars of Fortune", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "You receive random items", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Pillars of Fortune", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

