
#> switch:maps/survival/fireblast_cookie/regeneration_on_marker
#
# @within	switch:maps/survival/fireblast_cookie/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_fireblast_cookie_y switch.data

execute if score #rg_fireblast_cookie_mod switch.data matches 0 at @s in switch:game run particle cloud 12005 ~0.5 -7963 5 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 0 at @s run clone from minecraft:overworld 12000 ~ -8000 12010 ~ -7925 to switch:game 12000 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 1 at @s in switch:game run particle cloud 12015 ~0.5 -7963 4 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 1 at @s run clone from minecraft:overworld 12011 ~ -8000 12020 ~ -7925 to switch:game 12011 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 2 at @s in switch:game run particle cloud 12026 ~0.5 -7963 5 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 2 at @s run clone from minecraft:overworld 12021 ~ -8000 12031 ~ -7925 to switch:game 12021 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 3 at @s in switch:game run particle cloud 12037 ~0.5 -7963 5 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 3 at @s run clone from minecraft:overworld 12032 ~ -8000 12042 ~ -7925 to switch:game 12032 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 4 at @s in switch:game run particle cloud 12048 ~0.5 -7963 5 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 4 at @s run clone from minecraft:overworld 12043 ~ -8000 12053 ~ -7925 to switch:game 12043 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 5 at @s in switch:game run particle cloud 12058 ~0.5 -7963 4 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 5 at @s run clone from minecraft:overworld 12054 ~ -8000 12063 ~ -7925 to switch:game 12054 ~0 -8000 strict replace force

execute if score #rg_fireblast_cookie_mod switch.data matches 6 at @s in switch:game run particle cloud 12069 ~0.5 -7963 5 0 18 0 250 force
execute if score #rg_fireblast_cookie_mod switch.data matches 6 at @s run clone from minecraft:overworld 12064 ~ -8000 12075 ~ -7925 to switch:game 12064 ~0 -8000 strict replace force

scoreboard players add #rg_fireblast_cookie_mod switch.data 1
execute if score #rg_fireblast_cookie_mod switch.data matches 7 in switch:game run kill @e[type=item,x=12037,y=100,z=-7962,distance=..1000]
execute if score #rg_fireblast_cookie_mod switch.data matches 7 run scoreboard players add #rg_fireblast_cookie_y switch.data 1
execute if score #rg_fireblast_cookie_mod switch.data matches 7 run scoreboard players set #rg_fireblast_cookie_mod switch.data 0

kill @s

