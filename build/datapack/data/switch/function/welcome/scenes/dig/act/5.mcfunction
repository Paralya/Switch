
#> switch:welcome/scenes/dig/act/5
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/act
#

execute if score @s switch.data matches 556..556 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 578..578 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 592..592 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 596..596 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 604..604 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 624..625 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 630..630 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 642..642 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 647..647 run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 569..569 run swing @s mainhand whack 6
execute if score @s switch.data matches 588..589 run swing @s mainhand whack 6
execute if score @s switch.data matches 592..592 run swing @s mainhand whack 6
execute if score @s switch.data matches 605..606 run swing @s mainhand whack 6
execute if score @s switch.data matches 608..608 run swing @s mainhand whack 6
execute if score @s switch.data matches 622..624 run swing @s mainhand whack 6
execute if score @s switch.data matches 640..640 run swing @s mainhand whack 6
execute if score @s switch.data matches 642..643 run swing @s mainhand whack 6
execute if score @s switch.data matches 646..648 run swing @s mainhand whack 6
execute if score @s switch.data matches 651..653 run swing @s mainhand whack 6
execute if score @s switch.data matches 659..659 run swing @s mainhand whack 6
execute if score @s switch.data matches 611..612 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 624..630 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 642..649 run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 569 run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 569 run summon block_display 2042.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 588 run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 588 run summon block_display 2039.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 589 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 589 run summon block_display 2038.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 592 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 592 run summon block_display 2038.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 605 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 605 run summon block_display 2038.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 606 run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 606 run summon block_display 2038.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 608 run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 608 run summon block_display 2037.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 622 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 622 run summon block_display 2040.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 623 run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 623 run summon block_display 2040.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 624 run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 624 run summon block_display 2041.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 640 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 640 run summon block_display 2045.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 642 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 642 run summon block_display 2044.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 643 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 643 run summon block_display 2045.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 646 run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 646 run summon block_display 2046.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 647 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 647 run summon block_display 2045.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 648 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 648 run summon block_display 2045.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 651 run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 651 run summon block_display 2045.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 652 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 652 run summon block_display 2044.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 653 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 653 run summon block_display 2044.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score @s switch.data matches 659 run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute if score @s switch.data matches 659 run summon block_display 2044.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

