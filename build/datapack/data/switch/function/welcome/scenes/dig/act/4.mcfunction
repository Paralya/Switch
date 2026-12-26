
#> switch:welcome/scenes/dig/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/act
#

execute if score @s switch.data matches 434..442 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 454..457 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 469..475 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 441..441 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 454..454 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 469..469 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 474..474 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 487..487 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 504..505 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 523..523 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 536..536 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 541..541 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 451..451 run swing @s mainhand whack 6
execute if score @s switch.data matches 453..453 run swing @s mainhand whack 6
execute if score @s switch.data matches 455..456 run swing @s mainhand whack 6
execute if score @s switch.data matches 466..467 run swing @s mainhand whack 6
execute if score @s switch.data matches 469..471 run swing @s mainhand whack 6
execute if score @s switch.data matches 500..500 run swing @s mainhand whack 6
execute if score @s switch.data matches 502..504 run swing @s mainhand whack 6
execute if score @s switch.data matches 507..507 run swing @s mainhand whack 6
execute if score @s switch.data matches 521..521 run swing @s mainhand whack 6
execute if score @s switch.data matches 523..524 run swing @s mainhand whack 6
execute if score @s switch.data matches 528..528 run swing @s mainhand whack 6
execute if score @s switch.data matches 451 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 451 run summon block_display 2041.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 453 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 453 run summon block_display 2042.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 455 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 455 run summon block_display 2041.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 456 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 456 run summon block_display 2040.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 466 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 466 run summon block_display 2040.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 467 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 467 run summon block_display 2039.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 469 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 469 run summon block_display 2040.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 470 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 470 run summon block_display 2039.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 471 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 471 run summon block_display 2038.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 500 run particle block{block_state:"minecraft:snow_block"} 2036.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 500 run summon block_display 2036.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 502 run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 502 run summon block_display 2037.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 503 run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5969.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 503 run summon block_display 2037.0 76.0 -5970.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 504 run particle block{block_state:"minecraft:snow_block"} 2036.5 75.5 -5969.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 504 run summon block_display 2036.0 76.0 -5970.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 507 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5969.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 507 run summon block_display 2038.0 76.0 -5970.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 521 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 521 run summon block_display 2039.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 523 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 523 run summon block_display 2041.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 524 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 524 run summon block_display 2042.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 528 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 528 run summon block_display 2042.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

