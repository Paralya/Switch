
#> switch:welcome/journey/moment/1770
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1770_1771
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[-2.0,88.0,-22.0],Rotation:[-6.0f,18.0f],OnGround:0b}
title @s times 6 28 8
title @s subtitle {"selector":"@s","color":"#4fd8ff"}
title @s[scores={switch.welcome.language=10}] title {"text":"Bienvenue","color":"#fbf8ed"}
title @s[scores={switch.welcome.language=11}] title {"text":"Welcome","color":"#fbf8ed"}
execute at @s run playsound block.note_block.harp ambient @s ^-53333 ^150849 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

