
#> switch:maps/survival/boat_race_1/regeneration_on_marker
#
# @within	switch:maps/survival/boat_race_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_boat_race_1_y switch.data

execute if score #rg_boat_race_1_mod switch.data matches 0 at @s in switch:game run particle cloud 2 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ -4000 5 ~ -3743 to switch:game 0 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 1 at @s in switch:game run particle cloud 8 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 6 ~ -4000 11 ~ -3743 to switch:game 6 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 2 at @s in switch:game run particle cloud 14 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 12 ~ -4000 17 ~ -3743 to switch:game 12 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 3 at @s in switch:game run particle cloud 20 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 18 ~ -4000 23 ~ -3743 to switch:game 18 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 4 at @s in switch:game run particle cloud 26 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 24 ~ -4000 28 ~ -3743 to switch:game 24 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 5 at @s in switch:game run particle cloud 31 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 5 at @s run clone from minecraft:overworld 29 ~ -4000 34 ~ -3743 to switch:game 29 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 6 at @s in switch:game run particle cloud 37 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 6 at @s run clone from minecraft:overworld 35 ~ -4000 40 ~ -3743 to switch:game 35 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 7 at @s in switch:game run particle cloud 43 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 7 at @s run clone from minecraft:overworld 41 ~ -4000 46 ~ -3743 to switch:game 41 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 8 at @s in switch:game run particle cloud 49 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 8 at @s run clone from minecraft:overworld 47 ~ -4000 52 ~ -3743 to switch:game 47 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 9 at @s in switch:game run particle cloud 55 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 9 at @s run clone from minecraft:overworld 53 ~ -4000 58 ~ -3743 to switch:game 53 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 10 at @s in switch:game run particle cloud 61 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 10 at @s run clone from minecraft:overworld 59 ~ -4000 64 ~ -3743 to switch:game 59 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 11 at @s in switch:game run particle cloud 67 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 11 at @s run clone from minecraft:overworld 65 ~ -4000 70 ~ -3743 to switch:game 65 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 12 at @s in switch:game run particle cloud 73 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 12 at @s run clone from minecraft:overworld 71 ~ -4000 76 ~ -3743 to switch:game 71 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 13 at @s in switch:game run particle cloud 79 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 13 at @s run clone from minecraft:overworld 77 ~ -4000 82 ~ -3743 to switch:game 77 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 14 at @s in switch:game run particle cloud 85 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 14 at @s run clone from minecraft:overworld 83 ~ -4000 87 ~ -3743 to switch:game 83 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 15 at @s in switch:game run particle cloud 90 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 15 at @s run clone from minecraft:overworld 88 ~ -4000 93 ~ -3743 to switch:game 88 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 16 at @s in switch:game run particle cloud 96 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 16 at @s run clone from minecraft:overworld 94 ~ -4000 99 ~ -3743 to switch:game 94 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 17 at @s in switch:game run particle cloud 102 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 17 at @s run clone from minecraft:overworld 100 ~ -4000 105 ~ -3743 to switch:game 100 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 18 at @s in switch:game run particle cloud 108 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 18 at @s run clone from minecraft:overworld 106 ~ -4000 111 ~ -3743 to switch:game 106 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 19 at @s in switch:game run particle cloud 114 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 19 at @s run clone from minecraft:overworld 112 ~ -4000 117 ~ -3743 to switch:game 112 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 20 at @s in switch:game run particle cloud 120 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 20 at @s run clone from minecraft:overworld 118 ~ -4000 123 ~ -3743 to switch:game 118 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 21 at @s in switch:game run particle cloud 126 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 21 at @s run clone from minecraft:overworld 124 ~ -4000 129 ~ -3743 to switch:game 124 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 22 at @s in switch:game run particle cloud 132 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 22 at @s run clone from minecraft:overworld 130 ~ -4000 135 ~ -3743 to switch:game 130 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 23 at @s in switch:game run particle cloud 138 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 23 at @s run clone from minecraft:overworld 136 ~ -4000 141 ~ -3743 to switch:game 136 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 24 at @s in switch:game run particle cloud 144 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 24 at @s run clone from minecraft:overworld 142 ~ -4000 146 ~ -3743 to switch:game 142 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 25 at @s in switch:game run particle cloud 149 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 25 at @s run clone from minecraft:overworld 147 ~ -4000 152 ~ -3743 to switch:game 147 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 26 at @s in switch:game run particle cloud 155 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 26 at @s run clone from minecraft:overworld 153 ~ -4000 158 ~ -3743 to switch:game 153 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 27 at @s in switch:game run particle cloud 161 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 27 at @s run clone from minecraft:overworld 159 ~ -4000 164 ~ -3743 to switch:game 159 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 28 at @s in switch:game run particle cloud 167 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 28 at @s run clone from minecraft:overworld 165 ~ -4000 170 ~ -3743 to switch:game 165 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 29 at @s in switch:game run particle cloud 173 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 29 at @s run clone from minecraft:overworld 171 ~ -4000 176 ~ -3743 to switch:game 171 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 30 at @s in switch:game run particle cloud 179 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 30 at @s run clone from minecraft:overworld 177 ~ -4000 182 ~ -3743 to switch:game 177 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 31 at @s in switch:game run particle cloud 185 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 31 at @s run clone from minecraft:overworld 183 ~ -4000 188 ~ -3743 to switch:game 183 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 32 at @s in switch:game run particle cloud 191 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 32 at @s run clone from minecraft:overworld 189 ~ -4000 194 ~ -3743 to switch:game 189 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 33 at @s in switch:game run particle cloud 197 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 33 at @s run clone from minecraft:overworld 195 ~ -4000 199 ~ -3743 to switch:game 195 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 34 at @s in switch:game run particle cloud 202 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 34 at @s run clone from minecraft:overworld 200 ~ -4000 205 ~ -3743 to switch:game 200 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 35 at @s in switch:game run particle cloud 208 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 35 at @s run clone from minecraft:overworld 206 ~ -4000 211 ~ -3743 to switch:game 206 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 36 at @s in switch:game run particle cloud 214 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 36 at @s run clone from minecraft:overworld 212 ~ -4000 217 ~ -3743 to switch:game 212 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 37 at @s in switch:game run particle cloud 220 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 37 at @s run clone from minecraft:overworld 218 ~ -4000 223 ~ -3743 to switch:game 218 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 38 at @s in switch:game run particle cloud 226 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 38 at @s run clone from minecraft:overworld 224 ~ -4000 229 ~ -3743 to switch:game 224 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 39 at @s in switch:game run particle cloud 232 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 39 at @s run clone from minecraft:overworld 230 ~ -4000 235 ~ -3743 to switch:game 230 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 40 at @s in switch:game run particle cloud 238 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 40 at @s run clone from minecraft:overworld 236 ~ -4000 241 ~ -3743 to switch:game 236 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 41 at @s in switch:game run particle cloud 244 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 41 at @s run clone from minecraft:overworld 242 ~ -4000 247 ~ -3743 to switch:game 242 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 42 at @s in switch:game run particle cloud 250 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 42 at @s run clone from minecraft:overworld 248 ~ -4000 253 ~ -3743 to switch:game 248 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 43 at @s in switch:game run particle cloud 256 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 43 at @s run clone from minecraft:overworld 254 ~ -4000 258 ~ -3743 to switch:game 254 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 44 at @s in switch:game run particle cloud 261 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 44 at @s run clone from minecraft:overworld 259 ~ -4000 264 ~ -3743 to switch:game 259 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 45 at @s in switch:game run particle cloud 267 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 45 at @s run clone from minecraft:overworld 265 ~ -4000 270 ~ -3743 to switch:game 265 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 46 at @s in switch:game run particle cloud 273 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 46 at @s run clone from minecraft:overworld 271 ~ -4000 276 ~ -3743 to switch:game 271 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 47 at @s in switch:game run particle cloud 279 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 47 at @s run clone from minecraft:overworld 277 ~ -4000 282 ~ -3743 to switch:game 277 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 48 at @s in switch:game run particle cloud 285 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 48 at @s run clone from minecraft:overworld 283 ~ -4000 288 ~ -3743 to switch:game 283 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 49 at @s in switch:game run particle cloud 291 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 49 at @s run clone from minecraft:overworld 289 ~ -4000 294 ~ -3743 to switch:game 289 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 50 at @s in switch:game run particle cloud 297 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 50 at @s run clone from minecraft:overworld 295 ~ -4000 300 ~ -3743 to switch:game 295 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 51 at @s in switch:game run particle cloud 303 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 51 at @s run clone from minecraft:overworld 301 ~ -4000 306 ~ -3743 to switch:game 301 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 52 at @s in switch:game run particle cloud 309 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 52 at @s run clone from minecraft:overworld 307 ~ -4000 312 ~ -3743 to switch:game 307 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 53 at @s in switch:game run particle cloud 315 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 53 at @s run clone from minecraft:overworld 313 ~ -4000 317 ~ -3743 to switch:game 313 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 54 at @s in switch:game run particle cloud 320 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 54 at @s run clone from minecraft:overworld 318 ~ -4000 323 ~ -3743 to switch:game 318 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 55 at @s in switch:game run particle cloud 326 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 55 at @s run clone from minecraft:overworld 324 ~ -4000 329 ~ -3743 to switch:game 324 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 56 at @s in switch:game run particle cloud 332 ~0.5 -3872 2 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 56 at @s run clone from minecraft:overworld 330 ~ -4000 335 ~ -3743 to switch:game 330 ~0 -4000 strict replace force

execute if score #rg_boat_race_1_mod switch.data matches 57 at @s in switch:game run particle cloud 339 ~0.5 -3872 3 0 64 0 250 force
execute if score #rg_boat_race_1_mod switch.data matches 57 at @s run clone from minecraft:overworld 336 ~ -4000 342 ~ -3743 to switch:game 336 ~0 -4000 strict replace force

scoreboard players add #rg_boat_race_1_mod switch.data 1
execute if score #rg_boat_race_1_mod switch.data matches 58 in switch:game run kill @e[type=item,x=171,y=100,z=-3871,distance=..1000]
execute if score #rg_boat_race_1_mod switch.data matches 58 run scoreboard players add #rg_boat_race_1_y switch.data 1
execute if score #rg_boat_race_1_mod switch.data matches 58 run scoreboard players set #rg_boat_race_1_mod switch.data 0

kill @s

