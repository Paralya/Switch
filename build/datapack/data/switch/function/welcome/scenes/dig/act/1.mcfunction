
#> switch:welcome/scenes/dig/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/act
#

execute if score @s switch.data matches 115..135 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 122..122 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 128..128 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 134..134 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 140..140 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 155..155 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 168..168 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 182..182 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 147..147 run swing @s mainhand whack 6
execute if score @s switch.data matches 149..149 run swing @s mainhand whack 6
execute if score @s switch.data matches 151..151 run swing @s mainhand whack 6
execute if score @s switch.data matches 155..157 run swing @s mainhand whack 6
execute if score @s switch.data matches 159..160 run swing @s mainhand whack 6
execute if score @s switch.data matches 165..165 run swing @s mainhand whack 6
execute if score @s switch.data matches 167..167 run swing @s mainhand whack 6
execute if score @s switch.data matches 170..171 run swing @s mainhand whack 6
execute if score @s switch.data matches 175..175 run swing @s mainhand whack 6
execute if score @s switch.data matches 179..180 run swing @s mainhand whack 6
execute if score @s switch.data matches 183..183 run swing @s mainhand whack 6
execute if score @s switch.data matches 147 run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 147 run execute positioned 2037.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 147 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2037.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 149 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 149 run execute positioned 2038.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 149 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5936.5 4 0.8
execute if score @s switch.data matches 151 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 151 run execute positioned 2038.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 151 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 155 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 155 run execute positioned 2039.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 155 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 156 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 156 run execute positioned 2039.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 156 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 157 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 157 run execute positioned 2038.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 157 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 159 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 159 run execute positioned 2040.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 159 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 160 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 160 run execute positioned 2040.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 160 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 165 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 165 run execute positioned 2040.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 165 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5937.5 4 0.8
execute if score @s switch.data matches 167 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 167 run execute positioned 2041.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 167 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5937.5 4 0.8
execute if score @s switch.data matches 170 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 170 run execute positioned 2041.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 170 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5938.5 4 0.8
execute if score @s switch.data matches 171 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 171 run execute positioned 2040.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 171 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5938.5 4 0.8
execute if score @s switch.data matches 175 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 175 run execute positioned 2041.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 175 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 179 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 179 run execute positioned 2042.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 179 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 180 run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 180 run execute positioned 2043.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 180 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5935.5 4 0.8
execute if score @s switch.data matches 183 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 183 run execute positioned 2042.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute if score @s switch.data matches 183 run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5934.5 4 0.8
execute if score @s switch.data matches 203 run particle lava ~ 69.9 ~ 0.3 0.1 0.3 0 24 force @a[distance=..64]
execute if score @s switch.data matches 203 run particle large_smoke ~ 69.9 ~ 0.3 0.3 0.3 0.03 12 force @a[distance=..64]
execute if score @s switch.data matches 203 run playsound minecraft:entity.player.hurt_on_fire ambient @a[distance=..64] ~ ~ ~ 2
execute if score @s switch.data matches 203 run playsound minecraft:entity.generic.burn ambient @a[distance=..64] ~ ~ ~ 1 2

