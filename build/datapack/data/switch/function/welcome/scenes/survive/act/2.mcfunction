
#> switch:welcome/scenes/survive/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/act
#

execute if score @s switch.data matches 237 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 237 run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 237 run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 237 run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 240..247 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 259..276 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 285..290 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 300..310 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 322..326 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 335..339 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 352..352 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 246..246 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 259..259 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 264..264 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 269..269 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 274..274 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 286..286 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 300..300 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 305..305 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 322..323 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 335..335 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 352..352 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 276 run damage @s 1
execute if score @s switch.data matches 276 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 276 run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 290 run damage @s 1
execute if score @s switch.data matches 290 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 290 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 289 run swing @s mainhand whack 6
execute if score @s switch.data matches 308 run swing @s mainhand whack 6
execute if score @s switch.data matches 312 run swing @s mainhand whack 6
execute if score @s switch.data matches 339 run damage @s 1
execute if score @s switch.data matches 339 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 339 run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1

