
#> switch:maps/survival/airship_fortress/regeneration_on_marker
#
# @within	switch:maps/survival/airship_fortress/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_airship_fortress_y switch.data

execute if score #rg_airship_fortress_mod switch.data matches 0 at @s in switch:game run particle cloud 7172 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 0 at @s run clone from minecraft:overworld 7169 ~ -5149 7175 ~ -4950 to switch:game 7169 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 1 at @s in switch:game run particle cloud 7179 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 1 at @s run clone from minecraft:overworld 7176 ~ -5149 7182 ~ -4950 to switch:game 7176 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 2 at @s in switch:game run particle cloud 7186 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 2 at @s run clone from minecraft:overworld 7183 ~ -5149 7189 ~ -4950 to switch:game 7183 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 3 at @s in switch:game run particle cloud 7193 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 3 at @s run clone from minecraft:overworld 7190 ~ -5149 7196 ~ -4950 to switch:game 7190 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 4 at @s in switch:game run particle cloud 7200 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 4 at @s run clone from minecraft:overworld 7197 ~ -5149 7203 ~ -4950 to switch:game 7197 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 5 at @s in switch:game run particle cloud 7207 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 5 at @s run clone from minecraft:overworld 7204 ~ -5149 7210 ~ -4950 to switch:game 7204 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 6 at @s in switch:game run particle cloud 7214 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 6 at @s run clone from minecraft:overworld 7211 ~ -5149 7217 ~ -4950 to switch:game 7211 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 7 at @s in switch:game run particle cloud 7221 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 7 at @s run clone from minecraft:overworld 7218 ~ -5149 7224 ~ -4950 to switch:game 7218 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 8 at @s in switch:game run particle cloud 7228 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 8 at @s run clone from minecraft:overworld 7225 ~ -5149 7231 ~ -4950 to switch:game 7225 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 9 at @s in switch:game run particle cloud 7235 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 9 at @s run clone from minecraft:overworld 7232 ~ -5149 7238 ~ -4950 to switch:game 7232 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 10 at @s in switch:game run particle cloud 7242 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 10 at @s run clone from minecraft:overworld 7239 ~ -5149 7245 ~ -4950 to switch:game 7239 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 11 at @s in switch:game run particle cloud 7249 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 11 at @s run clone from minecraft:overworld 7246 ~ -5149 7252 ~ -4950 to switch:game 7246 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 12 at @s in switch:game run particle cloud 7256 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 12 at @s run clone from minecraft:overworld 7253 ~ -5149 7259 ~ -4950 to switch:game 7253 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 13 at @s in switch:game run particle cloud 7263 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 13 at @s run clone from minecraft:overworld 7260 ~ -5149 7266 ~ -4950 to switch:game 7260 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 14 at @s in switch:game run particle cloud 7270 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 14 at @s run clone from minecraft:overworld 7267 ~ -5149 7273 ~ -4950 to switch:game 7267 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 15 at @s in switch:game run particle cloud 7277 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 15 at @s run clone from minecraft:overworld 7274 ~ -5149 7280 ~ -4950 to switch:game 7274 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 16 at @s in switch:game run particle cloud 7284 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 16 at @s run clone from minecraft:overworld 7281 ~ -5149 7287 ~ -4950 to switch:game 7281 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 17 at @s in switch:game run particle cloud 7291 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 17 at @s run clone from minecraft:overworld 7288 ~ -5149 7294 ~ -4950 to switch:game 7288 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 18 at @s in switch:game run particle cloud 7298 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 18 at @s run clone from minecraft:overworld 7295 ~ -5149 7301 ~ -4950 to switch:game 7295 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 19 at @s in switch:game run particle cloud 7305 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 19 at @s run clone from minecraft:overworld 7302 ~ -5149 7308 ~ -4950 to switch:game 7302 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 20 at @s in switch:game run particle cloud 7312 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 20 at @s run clone from minecraft:overworld 7309 ~ -5149 7315 ~ -4950 to switch:game 7309 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 21 at @s in switch:game run particle cloud 7319 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 21 at @s run clone from minecraft:overworld 7316 ~ -5149 7322 ~ -4950 to switch:game 7316 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 22 at @s in switch:game run particle cloud 7326 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 22 at @s run clone from minecraft:overworld 7323 ~ -5149 7329 ~ -4950 to switch:game 7323 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 23 at @s in switch:game run particle cloud 7333 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 23 at @s run clone from minecraft:overworld 7330 ~ -5149 7336 ~ -4950 to switch:game 7330 ~0 -5149 strict replace force

execute if score #rg_airship_fortress_mod switch.data matches 24 at @s in switch:game run particle cloud 7340 ~0.5 -5050 3 0 49 0 250 force
execute if score #rg_airship_fortress_mod switch.data matches 24 at @s run clone from minecraft:overworld 7337 ~ -5149 7344 ~ -4950 to switch:game 7337 ~0 -5149 strict replace force

scoreboard players add #rg_airship_fortress_mod switch.data 1
execute if score #rg_airship_fortress_mod switch.data matches 25 in switch:game run kill @e[type=item,x=7256,y=70,z=-5049,distance=..1000]
execute if score #rg_airship_fortress_mod switch.data matches 25 run scoreboard players add #rg_airship_fortress_y switch.data 1
execute if score #rg_airship_fortress_mod switch.data matches 25 run scoreboard players set #rg_airship_fortress_mod switch.data 0

kill @s

