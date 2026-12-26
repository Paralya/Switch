
#> switch:welcome/scenes/dig/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/act
#

execute if score @s switch.data matches 206..216 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 219..222 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 244..244 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 256..259 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 273..280 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 292..292 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 213..213 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 221..221 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 234..235 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 256..256 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 260..260 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 273..273 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 279..279 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 292..292 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 309..309 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 223..223 run swing @s mainhand whack 6
execute if score @s switch.data matches 229..230 run swing @s mainhand whack 6
execute if score @s switch.data matches 232..233 run swing @s mainhand whack 6
execute if score @s switch.data matches 253..254 run swing @s mainhand whack 6
execute if score @s switch.data matches 256..259 run swing @s mainhand whack 6
execute if score @s switch.data matches 261..261 run swing @s mainhand whack 6
execute if score @s switch.data matches 274..274 run swing @s mainhand whack 6
execute if score @s switch.data matches 278..279 run swing @s mainhand whack 6
execute if score @s switch.data matches 281..281 run swing @s mainhand whack 6
execute if score @s switch.data matches 223 run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 223 run summon block_display 2047.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 229 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 229 run summon block_display 2046.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 230 run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 230 run summon block_display 2047.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 232 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 232 run summon block_display 2046.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 233 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5950.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 233 run summon block_display 2046.0 76.0 -5951.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 253 run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 253 run summon block_display 2050.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 254 run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 254 run summon block_display 2050.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 256 run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 256 run summon block_display 2051.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 257 run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 257 run summon block_display 2052.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 258 run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 258 run summon block_display 2051.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 259 run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 259 run summon block_display 2052.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 261 run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 261 run summon block_display 2052.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 274 run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 274 run summon block_display 2051.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 278 run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 278 run summon block_display 2052.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 279 run particle block{block_state:"minecraft:snow_block"} 2053.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 279 run summon block_display 2053.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 281 run particle block{block_state:"minecraft:snow_block"} 2053.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 281 run summon block_display 2053.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

