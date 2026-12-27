
#> switch:welcome/journey/world/136
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/135_138
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2033.15,78.79,-5934.3],Rotation:[238.48f,6.81f],OnGround:0b}
tp 5317c4-0-0-1-0 2035.329 77.166 -5936.82 -74.241 9.548
tp 5317c4-0-0-1-1 2040.303 76.0 -5936.786 -256.45 -3.809
tp 5317c4-0-0-1-2 2045.316 77.024 -5949.736 -140.462 42.072
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2047.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2047.572 76.42 -5952.608 33.929 27.1
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5949.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2045.0 76.0 -5950.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2043.877 76.42 -5963.562 127.804 24.953
tp 5317c4-0-0-1-5 2039.611 76.0 -5965.894 -63.878 37.71
title @s times 4 66 6
title @s[scores={switch.welcome.language=10}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Creusez sous les autres", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=10}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Spleef", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Dig under the other players", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Spleef", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

