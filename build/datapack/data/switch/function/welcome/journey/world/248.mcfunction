
#> switch:welcome/journey/world/248
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/247_250
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.45,134.74,-9977.56],Rotation:[-5.32f,-0.18f],OnGround:0b}
tp 5317c4-0-0-2-0 10035.716 133.001 -9974.686 -25.08 -7.11
tp 5317c4-0-0-2-1 10028.488 132.0 -9974.678 -77.663 4.771
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-2 10040.784 133.001 -9975.29 18.846 4.824
tp 5317c4-0-0-2-3 10041.468 134.0 -9958.801 90.119 10.934
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-4 10047.777 135.122 -9959.232 88.47 13.581
tp 5317c4-0-0-2-5 10028.175 138.0 -9958.988 -86.637 9.433
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-6 10025.175 130.0 -9959.7 -90.119 8.538
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-6 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-7 10052.873 126.0 -9958.799 89.462 8.738
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10022.909 122.0 -9958.553 -90.218 8.716
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
title @s times 4 66 6
title @s[scores={switch.welcome.language=10}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Archers contre grimpeurs", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=10}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Guy Shooter", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] subtitle {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Archers versus climbers", "color": "#e0e0e0"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s[scores={switch.welcome.language=11}] title {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Guy Shooter", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

