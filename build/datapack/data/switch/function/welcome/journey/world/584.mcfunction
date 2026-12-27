
#> switch:welcome/journey/world/584
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/583_586
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.2,122.25,10058.59],Rotation:[-33.3f,10.31f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.065 120.0 10061.637 -6.929 -0.611
tp 5317c4-0-0-5-1 6062.163 120.0 10062.231 5.908 0.405
tp 5317c4-0-0-5-2 6059.884 120.0 10070.336 178.037 4.961
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6069.813 120.0 10060.701 83.248 4.009
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.233 3.662
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 90.346 2.349
title @s times 4 66 6
title @s[scores={switch.welcome.language=10}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Survivez jusqu'aux renforts", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=10}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Infected", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Survive until help arrives", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Infected", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

