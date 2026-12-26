
#> switch:welcome/scenes/dig/act/0
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/act
#

execute if score @s switch.data matches 1..8 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 20..21 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 33..36 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 39..39 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 51..53 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 65..66 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 78..79 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 97..101 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 8..8 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 20..20 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 33..34 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 51..51 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 65..65 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 78..78 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 80..80 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 100..100 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 31..32 run swing @s mainhand whack 6
execute if score @s switch.data matches 34..35 run swing @s mainhand whack 6
execute if score @s switch.data matches 39..39 run swing @s mainhand whack 6
execute if score @s switch.data matches 44..44 run swing @s mainhand whack 6
execute if score @s switch.data matches 46..46 run swing @s mainhand whack 6
execute if score @s switch.data matches 48..48 run swing @s mainhand whack 6
execute if score @s switch.data matches 53..55 run swing @s mainhand whack 6
execute if score @s switch.data matches 57..57 run swing @s mainhand whack 6
execute if score @s switch.data matches 61..63 run swing @s mainhand whack 6
execute if score @s switch.data matches 65..69 run swing @s mainhand whack 6
execute if score @s switch.data matches 71..71 run swing @s mainhand whack 6
execute if score @s switch.data matches 74..75 run swing @s mainhand whack 6
execute if score @s switch.data matches 79..80 run swing @s mainhand whack 6
execute if score @s switch.data matches 82..82 run swing @s mainhand whack 6
execute if score @s switch.data matches 90..90 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 94..94 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 92..92 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 96..96 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 31 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 31 run execute positioned 2039.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 31 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 32 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 32 run execute positioned 2040.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 32 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 34 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 34 run execute positioned 2041.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 34 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 35 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 35 run execute positioned 2042.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 35 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 39 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 39 run execute positioned 2042.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 39 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5937.5 4 0.8
execute if score @s switch.data matches 44 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 44 run execute positioned 2042.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 44 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5938.5 4 0.8
execute if score @s switch.data matches 46 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 46 run execute positioned 2043.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 46 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5938.5 4 0.8
execute if score @s switch.data matches 48 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 48 run execute positioned 2043.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 48 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5937.5 4 0.8
execute if score @s switch.data matches 53 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 53 run execute positioned 2043.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 53 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 54 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 54 run execute positioned 2044.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 54 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 55 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 55 run execute positioned 2044.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 55 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 57 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 57 run execute positioned 2044.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 57 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 61 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 61 run execute positioned 2043.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 61 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 62 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 62 run execute positioned 2043.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 62 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5933.5 4 0.8
execute if score @s switch.data matches 63 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 63 run execute positioned 2044.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 63 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5933.5 4 0.8
execute if score @s switch.data matches 65 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 65 run execute positioned 2045.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 65 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2045.5 75.5 -5933.5 4 0.8
execute if score @s switch.data matches 66 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 66 run execute positioned 2045.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 66 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2045.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 67 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 67 run execute positioned 2046.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 67 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 68 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 68 run execute positioned 2046.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 68 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5933.5 4 0.8
execute if score @s switch.data matches 69 run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 69 run execute positioned 2047.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 69 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2047.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 71 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 71 run execute positioned 2046.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 71 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 74 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 74 run execute positioned 2046.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 74 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 75 run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 75 run execute positioned 2047.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 75 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2047.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 79 run particle block{block_state:"minecraft:snow_block"} 2048.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 79 run execute positioned 2048.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 79 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2048.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 80 run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 80 run execute positioned 2047.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 80 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2047.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 82 run particle block{block_state:"minecraft:snow_block"} 2049.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 82 run execute positioned 2049.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 82 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2049.5 75.5 -5936.5 4 0.8

