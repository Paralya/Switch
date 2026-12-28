
#> switch:maps/survival/switch_space/regeneration_on_marker
#
# @within	switch:maps/survival/switch_space/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_switch_space_y switch.data

execute if score #rg_switch_space_mod switch.data matches 0 at @s in switch:game run particle cloud -158 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 0 at @s run clone from minecraft:overworld -160 ~ -160 -156 ~ 160 to switch:game -160 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 1 at @s in switch:game run particle cloud -154 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 1 at @s run clone from minecraft:overworld -155 ~ -160 -152 ~ 160 to switch:game -155 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 2 at @s in switch:game run particle cloud -149 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 2 at @s run clone from minecraft:overworld -151 ~ -160 -147 ~ 160 to switch:game -151 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 3 at @s in switch:game run particle cloud -144 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 3 at @s run clone from minecraft:overworld -146 ~ -160 -142 ~ 160 to switch:game -146 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 4 at @s in switch:game run particle cloud -139 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 4 at @s run clone from minecraft:overworld -141 ~ -160 -137 ~ 160 to switch:game -141 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 5 at @s in switch:game run particle cloud -135 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 5 at @s run clone from minecraft:overworld -136 ~ -160 -133 ~ 160 to switch:game -136 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 6 at @s in switch:game run particle cloud -130 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 6 at @s run clone from minecraft:overworld -132 ~ -160 -128 ~ 160 to switch:game -132 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 7 at @s in switch:game run particle cloud -125 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 7 at @s run clone from minecraft:overworld -127 ~ -160 -123 ~ 160 to switch:game -127 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 8 at @s in switch:game run particle cloud -121 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 8 at @s run clone from minecraft:overworld -122 ~ -160 -119 ~ 160 to switch:game -122 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 9 at @s in switch:game run particle cloud -116 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 9 at @s run clone from minecraft:overworld -118 ~ -160 -114 ~ 160 to switch:game -118 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 10 at @s in switch:game run particle cloud -111 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 10 at @s run clone from minecraft:overworld -113 ~ -160 -109 ~ 160 to switch:game -113 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 11 at @s in switch:game run particle cloud -107 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 11 at @s run clone from minecraft:overworld -108 ~ -160 -105 ~ 160 to switch:game -108 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 12 at @s in switch:game run particle cloud -102 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 12 at @s run clone from minecraft:overworld -104 ~ -160 -100 ~ 160 to switch:game -104 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 13 at @s in switch:game run particle cloud -97 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 13 at @s run clone from minecraft:overworld -99 ~ -160 -95 ~ 160 to switch:game -99 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 14 at @s in switch:game run particle cloud -92 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 14 at @s run clone from minecraft:overworld -94 ~ -160 -90 ~ 160 to switch:game -94 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 15 at @s in switch:game run particle cloud -88 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 15 at @s run clone from minecraft:overworld -89 ~ -160 -86 ~ 160 to switch:game -89 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 16 at @s in switch:game run particle cloud -83 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 16 at @s run clone from minecraft:overworld -85 ~ -160 -81 ~ 160 to switch:game -85 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 17 at @s in switch:game run particle cloud -78 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 17 at @s run clone from minecraft:overworld -80 ~ -160 -76 ~ 160 to switch:game -80 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 18 at @s in switch:game run particle cloud -74 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 18 at @s run clone from minecraft:overworld -75 ~ -160 -72 ~ 160 to switch:game -75 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 19 at @s in switch:game run particle cloud -69 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 19 at @s run clone from minecraft:overworld -71 ~ -160 -67 ~ 160 to switch:game -71 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 20 at @s in switch:game run particle cloud -64 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 20 at @s run clone from minecraft:overworld -66 ~ -160 -62 ~ 160 to switch:game -66 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 21 at @s in switch:game run particle cloud -59 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 21 at @s run clone from minecraft:overworld -61 ~ -160 -57 ~ 160 to switch:game -61 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 22 at @s in switch:game run particle cloud -55 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 22 at @s run clone from minecraft:overworld -56 ~ -160 -53 ~ 160 to switch:game -56 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 23 at @s in switch:game run particle cloud -50 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 23 at @s run clone from minecraft:overworld -52 ~ -160 -48 ~ 160 to switch:game -52 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 24 at @s in switch:game run particle cloud -45 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 24 at @s run clone from minecraft:overworld -47 ~ -160 -43 ~ 160 to switch:game -47 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 25 at @s in switch:game run particle cloud -41 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 25 at @s run clone from minecraft:overworld -42 ~ -160 -39 ~ 160 to switch:game -42 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 26 at @s in switch:game run particle cloud -36 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 26 at @s run clone from minecraft:overworld -38 ~ -160 -34 ~ 160 to switch:game -38 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 27 at @s in switch:game run particle cloud -31 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 27 at @s run clone from minecraft:overworld -33 ~ -160 -29 ~ 160 to switch:game -33 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 28 at @s in switch:game run particle cloud -27 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 28 at @s run clone from minecraft:overworld -28 ~ -160 -25 ~ 160 to switch:game -28 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 29 at @s in switch:game run particle cloud -22 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 29 at @s run clone from minecraft:overworld -24 ~ -160 -20 ~ 160 to switch:game -24 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 30 at @s in switch:game run particle cloud -17 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 30 at @s run clone from minecraft:overworld -19 ~ -160 -15 ~ 160 to switch:game -19 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 31 at @s in switch:game run particle cloud -12 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 31 at @s run clone from minecraft:overworld -14 ~ -160 -10 ~ 160 to switch:game -14 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 32 at @s in switch:game run particle cloud -8 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 32 at @s run clone from minecraft:overworld -9 ~ -160 -6 ~ 160 to switch:game -9 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 33 at @s in switch:game run particle cloud -3 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 33 at @s run clone from minecraft:overworld -5 ~ -160 -1 ~ 160 to switch:game -5 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 34 at @s in switch:game run particle cloud 2 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 34 at @s run clone from minecraft:overworld 0 ~ -160 4 ~ 160 to switch:game 0 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 35 at @s in switch:game run particle cloud 6 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 35 at @s run clone from minecraft:overworld 5 ~ -160 8 ~ 160 to switch:game 5 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 36 at @s in switch:game run particle cloud 11 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 36 at @s run clone from minecraft:overworld 9 ~ -160 13 ~ 160 to switch:game 9 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 37 at @s in switch:game run particle cloud 16 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 37 at @s run clone from minecraft:overworld 14 ~ -160 18 ~ 160 to switch:game 14 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 38 at @s in switch:game run particle cloud 21 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 38 at @s run clone from minecraft:overworld 19 ~ -160 23 ~ 160 to switch:game 19 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 39 at @s in switch:game run particle cloud 25 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 39 at @s run clone from minecraft:overworld 24 ~ -160 27 ~ 160 to switch:game 24 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 40 at @s in switch:game run particle cloud 30 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 40 at @s run clone from minecraft:overworld 28 ~ -160 32 ~ 160 to switch:game 28 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 41 at @s in switch:game run particle cloud 35 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 41 at @s run clone from minecraft:overworld 33 ~ -160 37 ~ 160 to switch:game 33 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 42 at @s in switch:game run particle cloud 39 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 42 at @s run clone from minecraft:overworld 38 ~ -160 41 ~ 160 to switch:game 38 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 43 at @s in switch:game run particle cloud 44 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 43 at @s run clone from minecraft:overworld 42 ~ -160 46 ~ 160 to switch:game 42 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 44 at @s in switch:game run particle cloud 49 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 44 at @s run clone from minecraft:overworld 47 ~ -160 51 ~ 160 to switch:game 47 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 45 at @s in switch:game run particle cloud 53 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 45 at @s run clone from minecraft:overworld 52 ~ -160 55 ~ 160 to switch:game 52 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 46 at @s in switch:game run particle cloud 58 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 46 at @s run clone from minecraft:overworld 56 ~ -160 60 ~ 160 to switch:game 56 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 47 at @s in switch:game run particle cloud 63 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 47 at @s run clone from minecraft:overworld 61 ~ -160 65 ~ 160 to switch:game 61 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 48 at @s in switch:game run particle cloud 68 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 48 at @s run clone from minecraft:overworld 66 ~ -160 70 ~ 160 to switch:game 66 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 49 at @s in switch:game run particle cloud 72 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 49 at @s run clone from minecraft:overworld 71 ~ -160 74 ~ 160 to switch:game 71 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 50 at @s in switch:game run particle cloud 77 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 50 at @s run clone from minecraft:overworld 75 ~ -160 79 ~ 160 to switch:game 75 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 51 at @s in switch:game run particle cloud 82 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 51 at @s run clone from minecraft:overworld 80 ~ -160 84 ~ 160 to switch:game 80 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 52 at @s in switch:game run particle cloud 86 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 52 at @s run clone from minecraft:overworld 85 ~ -160 88 ~ 160 to switch:game 85 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 53 at @s in switch:game run particle cloud 91 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 53 at @s run clone from minecraft:overworld 89 ~ -160 93 ~ 160 to switch:game 89 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 54 at @s in switch:game run particle cloud 96 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 54 at @s run clone from minecraft:overworld 94 ~ -160 98 ~ 160 to switch:game 94 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 55 at @s in switch:game run particle cloud 101 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 55 at @s run clone from minecraft:overworld 99 ~ -160 103 ~ 160 to switch:game 99 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 56 at @s in switch:game run particle cloud 105 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 56 at @s run clone from minecraft:overworld 104 ~ -160 107 ~ 160 to switch:game 104 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 57 at @s in switch:game run particle cloud 110 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 57 at @s run clone from minecraft:overworld 108 ~ -160 112 ~ 160 to switch:game 108 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 58 at @s in switch:game run particle cloud 115 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 58 at @s run clone from minecraft:overworld 113 ~ -160 117 ~ 160 to switch:game 113 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 59 at @s in switch:game run particle cloud 119 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 59 at @s run clone from minecraft:overworld 118 ~ -160 121 ~ 160 to switch:game 118 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 60 at @s in switch:game run particle cloud 124 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 60 at @s run clone from minecraft:overworld 122 ~ -160 126 ~ 160 to switch:game 122 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 61 at @s in switch:game run particle cloud 129 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 61 at @s run clone from minecraft:overworld 127 ~ -160 131 ~ 160 to switch:game 127 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 62 at @s in switch:game run particle cloud 133 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 62 at @s run clone from minecraft:overworld 132 ~ -160 135 ~ 160 to switch:game 132 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 63 at @s in switch:game run particle cloud 138 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 63 at @s run clone from minecraft:overworld 136 ~ -160 140 ~ 160 to switch:game 136 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 64 at @s in switch:game run particle cloud 143 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 64 at @s run clone from minecraft:overworld 141 ~ -160 145 ~ 160 to switch:game 141 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 65 at @s in switch:game run particle cloud 148 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 65 at @s run clone from minecraft:overworld 146 ~ -160 150 ~ 160 to switch:game 146 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 66 at @s in switch:game run particle cloud 152 ~0.5 0 1 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 66 at @s run clone from minecraft:overworld 151 ~ -160 154 ~ 160 to switch:game 151 ~0 -160 strict replace force

execute if score #rg_switch_space_mod switch.data matches 67 at @s in switch:game run particle cloud 157 ~0.5 0 2 0 80 0 250 force
execute if score #rg_switch_space_mod switch.data matches 67 at @s run clone from minecraft:overworld 155 ~ -160 160 ~ 160 to switch:game 155 ~0 -160 strict replace force

scoreboard players add #rg_switch_space_mod switch.data 1
execute if score #rg_switch_space_mod switch.data matches 68 in switch:game run kill @e[type=item,x=0,y=-64,z=0,distance=..1000]
execute if score #rg_switch_space_mod switch.data matches 68 run scoreboard players add #rg_switch_space_y switch.data 1
execute if score #rg_switch_space_mod switch.data matches 68 run scoreboard players set #rg_switch_space_mod switch.data 0

kill @s

