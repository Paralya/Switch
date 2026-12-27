
#> switch:welcome/journey/world/360
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/359_362
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2065.63,126.89,2080.71],Rotation:[-92.65f,8.64f],OnGround:0b}
tp 5317c4-0-0-3-0 2075.964 122.5 2081.007 -89.566 22.343
execute as 5317c4-0-0-3-0 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-1 2074.673 124.024 2079.707 -90.831 32.618
tp 5317c4-0-0-3-2 2073.481 123.42 2081.499 -90.037 20.526
tp 5317c4-0-0-3-3 2071.796 124.166 2080.614 -90.479 16.254
tp 5317c4-0-0-3-4 2070.514 123.121 2081.003 -92.121 15.986
title @s times 4 66 6
title @s[scores={switch.welcome.language=10}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Des traîtres parmi vous", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=10}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Traitors Game", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Traitors are hiding among you", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Traitors Game", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

