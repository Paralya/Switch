
#> switch:maps/survival/nuketown_no_barrier/regeneration_on_marker
#
# @within	switch:maps/survival/nuketown_no_barrier/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_nuketown_no_barrier_y switch.data

execute if score #rg_nuketown_no_barrier_mod switch.data matches 0 at @s in switch:game run particle cloud 6002 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ -10000 6005 ~ -9780 to switch:game 6000 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 1 at @s in switch:game run particle cloud 6009 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 1 at @s run clone from minecraft:overworld 6006 ~ -10000 6012 ~ -9780 to switch:game 6006 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 2 at @s in switch:game run particle cloud 6015 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 2 at @s run clone from minecraft:overworld 6013 ~ -10000 6018 ~ -9780 to switch:game 6013 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 3 at @s in switch:game run particle cloud 6022 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 3 at @s run clone from minecraft:overworld 6019 ~ -10000 6025 ~ -9780 to switch:game 6019 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 4 at @s in switch:game run particle cloud 6028 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 4 at @s run clone from minecraft:overworld 6026 ~ -10000 6031 ~ -9780 to switch:game 6026 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 5 at @s in switch:game run particle cloud 6035 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 5 at @s run clone from minecraft:overworld 6032 ~ -10000 6038 ~ -9780 to switch:game 6032 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 6 at @s in switch:game run particle cloud 6041 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 6 at @s run clone from minecraft:overworld 6039 ~ -10000 6044 ~ -9780 to switch:game 6039 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 7 at @s in switch:game run particle cloud 6048 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 7 at @s run clone from minecraft:overworld 6045 ~ -10000 6051 ~ -9780 to switch:game 6045 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 8 at @s in switch:game run particle cloud 6054 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 8 at @s run clone from minecraft:overworld 6052 ~ -10000 6057 ~ -9780 to switch:game 6052 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 9 at @s in switch:game run particle cloud 6061 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 9 at @s run clone from minecraft:overworld 6058 ~ -10000 6064 ~ -9780 to switch:game 6058 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 10 at @s in switch:game run particle cloud 6067 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 10 at @s run clone from minecraft:overworld 6065 ~ -10000 6070 ~ -9780 to switch:game 6065 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 11 at @s in switch:game run particle cloud 6074 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 11 at @s run clone from minecraft:overworld 6071 ~ -10000 6077 ~ -9780 to switch:game 6071 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 12 at @s in switch:game run particle cloud 6080 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 12 at @s run clone from minecraft:overworld 6078 ~ -10000 6083 ~ -9780 to switch:game 6078 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 13 at @s in switch:game run particle cloud 6087 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 13 at @s run clone from minecraft:overworld 6084 ~ -10000 6090 ~ -9780 to switch:game 6084 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 14 at @s in switch:game run particle cloud 6093 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 14 at @s run clone from minecraft:overworld 6091 ~ -10000 6096 ~ -9780 to switch:game 6091 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 15 at @s in switch:game run particle cloud 6100 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 15 at @s run clone from minecraft:overworld 6097 ~ -10000 6103 ~ -9780 to switch:game 6097 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 16 at @s in switch:game run particle cloud 6106 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 16 at @s run clone from minecraft:overworld 6104 ~ -10000 6109 ~ -9780 to switch:game 6104 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 17 at @s in switch:game run particle cloud 6112 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 17 at @s run clone from minecraft:overworld 6110 ~ -10000 6115 ~ -9780 to switch:game 6110 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 18 at @s in switch:game run particle cloud 6119 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 18 at @s run clone from minecraft:overworld 6116 ~ -10000 6122 ~ -9780 to switch:game 6116 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 19 at @s in switch:game run particle cloud 6125 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 19 at @s run clone from minecraft:overworld 6123 ~ -10000 6128 ~ -9780 to switch:game 6123 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 20 at @s in switch:game run particle cloud 6132 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 20 at @s run clone from minecraft:overworld 6129 ~ -10000 6135 ~ -9780 to switch:game 6129 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 21 at @s in switch:game run particle cloud 6138 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 21 at @s run clone from minecraft:overworld 6136 ~ -10000 6141 ~ -9780 to switch:game 6136 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 22 at @s in switch:game run particle cloud 6145 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 22 at @s run clone from minecraft:overworld 6142 ~ -10000 6148 ~ -9780 to switch:game 6142 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 23 at @s in switch:game run particle cloud 6151 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 23 at @s run clone from minecraft:overworld 6149 ~ -10000 6154 ~ -9780 to switch:game 6149 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 24 at @s in switch:game run particle cloud 6158 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 24 at @s run clone from minecraft:overworld 6155 ~ -10000 6161 ~ -9780 to switch:game 6155 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 25 at @s in switch:game run particle cloud 6164 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 25 at @s run clone from minecraft:overworld 6162 ~ -10000 6167 ~ -9780 to switch:game 6162 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 26 at @s in switch:game run particle cloud 6171 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 26 at @s run clone from minecraft:overworld 6168 ~ -10000 6174 ~ -9780 to switch:game 6168 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 27 at @s in switch:game run particle cloud 6177 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 27 at @s run clone from minecraft:overworld 6175 ~ -10000 6180 ~ -9780 to switch:game 6175 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 28 at @s in switch:game run particle cloud 6184 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 28 at @s run clone from minecraft:overworld 6181 ~ -10000 6187 ~ -9780 to switch:game 6181 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 29 at @s in switch:game run particle cloud 6190 ~0.5 -9890 2 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 29 at @s run clone from minecraft:overworld 6188 ~ -10000 6193 ~ -9780 to switch:game 6188 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 30 at @s in switch:game run particle cloud 6197 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 30 at @s run clone from minecraft:overworld 6194 ~ -10000 6200 ~ -9780 to switch:game 6194 ~0 -10000 strict replace force

execute if score #rg_nuketown_no_barrier_mod switch.data matches 31 at @s in switch:game run particle cloud 6204 ~0.5 -9890 3 0 55 0 250 force
execute if score #rg_nuketown_no_barrier_mod switch.data matches 31 at @s run clone from minecraft:overworld 6201 ~ -10000 6207 ~ -9780 to switch:game 6201 ~0 -10000 strict replace force

scoreboard players add #rg_nuketown_no_barrier_mod switch.data 1
execute if score #rg_nuketown_no_barrier_mod switch.data matches 32 in switch:game run kill @e[type=item,x=6103,y=100,z=-9890,distance=..1000]
execute if score #rg_nuketown_no_barrier_mod switch.data matches 32 run scoreboard players add #rg_nuketown_no_barrier_y switch.data 1
execute if score #rg_nuketown_no_barrier_mod switch.data matches 32 run scoreboard players set #rg_nuketown_no_barrier_mod switch.data 0

kill @s

