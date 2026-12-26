
#> switch:welcome/scenes/survive/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/act
#

execute if score @s switch.data matches 149..149 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 161..161 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 173..173 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 184..184 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 194..194 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 202..202 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 209..209 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 225..226 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 232..232 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 204..213 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 225..234 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 163 run damage @s 1
execute if score @s switch.data matches 163 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 163 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 168 run damage @s 1
execute if score @s switch.data matches 168 run playsound minecraft:entity.zombie.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 168 run particle lava ~ ~1 ~ 0.35 0.5 0.35 0 5 force @a[distance=..64]
execute if score @s switch.data matches 175 run damage @s 1
execute if score @s switch.data matches 175 run playsound minecraft:entity.zombie.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 175 run particle lava ~ ~1 ~ 0.35 0.5 0.35 0 5 force @a[distance=..64]
execute if score @s switch.data matches 184 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 184 run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 184 run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 184 run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 184 run particle firework ~ ~1 ~ 0 0 0 0.25 50 force @a[distance=..64]
execute if score @s switch.data matches 184 run playsound minecraft:entity.firework_rocket.twinkle ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 166 run swing @s mainhand whack 6
execute if score @s switch.data matches 170 run swing @s mainhand whack 6
execute if score @s switch.data matches 200 run swing @s mainhand whack 6
execute if score @s switch.data matches 215 run swing @s mainhand whack 6
execute if score @s switch.data matches 220 run swing @s mainhand whack 6

