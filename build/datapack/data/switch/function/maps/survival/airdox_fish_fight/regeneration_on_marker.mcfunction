
#> switch:maps/survival/airdox_fish_fight/regeneration_on_marker
#
# @within	switch:maps/survival/airdox_fish_fight/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_airdox_fish_fight_y switch.data

execute if score #rg_airdox_fish_fight_mod switch.data matches 0 at @s in switch:game run particle cloud 3 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ -12000 7 ~ -11849 to switch:game 0 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 1 at @s in switch:game run particle cloud 12 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 1 at @s run clone from minecraft:overworld 8 ~ -12000 16 ~ -11849 to switch:game 8 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 2 at @s in switch:game run particle cloud 20 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 2 at @s run clone from minecraft:overworld 17 ~ -12000 24 ~ -11849 to switch:game 17 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 3 at @s in switch:game run particle cloud 29 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 3 at @s run clone from minecraft:overworld 25 ~ -12000 33 ~ -11849 to switch:game 25 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 4 at @s in switch:game run particle cloud 37 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 4 at @s run clone from minecraft:overworld 34 ~ -12000 41 ~ -11849 to switch:game 34 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 5 at @s in switch:game run particle cloud 46 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 5 at @s run clone from minecraft:overworld 42 ~ -12000 50 ~ -11849 to switch:game 42 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 6 at @s in switch:game run particle cloud 54 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 6 at @s run clone from minecraft:overworld 51 ~ -12000 58 ~ -11849 to switch:game 51 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 7 at @s in switch:game run particle cloud 63 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 7 at @s run clone from minecraft:overworld 59 ~ -12000 67 ~ -11849 to switch:game 59 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 8 at @s in switch:game run particle cloud 71 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 8 at @s run clone from minecraft:overworld 68 ~ -12000 75 ~ -11849 to switch:game 68 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 9 at @s in switch:game run particle cloud 79 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 9 at @s run clone from minecraft:overworld 76 ~ -12000 83 ~ -11849 to switch:game 76 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 10 at @s in switch:game run particle cloud 88 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 10 at @s run clone from minecraft:overworld 84 ~ -12000 92 ~ -11849 to switch:game 84 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 11 at @s in switch:game run particle cloud 96 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 11 at @s run clone from minecraft:overworld 93 ~ -12000 100 ~ -11849 to switch:game 93 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 12 at @s in switch:game run particle cloud 105 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 12 at @s run clone from minecraft:overworld 101 ~ -12000 109 ~ -11849 to switch:game 101 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 13 at @s in switch:game run particle cloud 113 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 13 at @s run clone from minecraft:overworld 110 ~ -12000 117 ~ -11849 to switch:game 110 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 14 at @s in switch:game run particle cloud 122 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 14 at @s run clone from minecraft:overworld 118 ~ -12000 126 ~ -11849 to switch:game 118 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 15 at @s in switch:game run particle cloud 130 ~0.5 -11925 3 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 15 at @s run clone from minecraft:overworld 127 ~ -12000 134 ~ -11849 to switch:game 127 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 16 at @s in switch:game run particle cloud 139 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 16 at @s run clone from minecraft:overworld 135 ~ -12000 143 ~ -11849 to switch:game 135 ~0 -12000 strict replace force

execute if score #rg_airdox_fish_fight_mod switch.data matches 17 at @s in switch:game run particle cloud 148 ~0.5 -11925 4 0 37 0 250 force
execute if score #rg_airdox_fish_fight_mod switch.data matches 17 at @s run clone from minecraft:overworld 144 ~ -12000 152 ~ -11849 to switch:game 144 ~0 -12000 strict replace force

scoreboard players add #rg_airdox_fish_fight_mod switch.data 1
execute if score #rg_airdox_fish_fight_mod switch.data matches 18 in switch:game run kill @e[type=item,x=76,y=100,z=-11924,distance=..1000]
execute if score #rg_airdox_fish_fight_mod switch.data matches 18 run scoreboard players add #rg_airdox_fish_fight_y switch.data 1
execute if score #rg_airdox_fish_fight_mod switch.data matches 18 run scoreboard players set #rg_airdox_fish_fight_mod switch.data 0

kill @s

