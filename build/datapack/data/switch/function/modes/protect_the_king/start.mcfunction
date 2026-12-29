
#> switch:modes/protect_the_king/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/protect_the_king/calls/start
#

execute as @a[tag=!detached] run gamemode survival @s
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] resistance 15 255 true
effect give @a[tag=!detached] regeneration 10 255 true
effect give @a[tag=!detached] weakness 15 255 true
effect give @a[tag=!detached] blindness 10 255 true
effect give @a[tag=!detached] slowness 8 255 true
function switch:utils/set_dynamic_time

## Placement de la map et des joueurs
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"protect_the_king", maps:["traitor_original","mushroom_plains","baby_park","snow_travel","cathedrale_liege","jayl_dark_forest","operation_pigclaw","dark_forest_hills","paralya_lobby_noel","zonweeb_highschool","hider_mansion","nuketown_no_barrier","lightium_spawn","paralya_lobby","stardust_spawn","stardust_boss_zone","stardust_boss_zone_nether","stardust_pvp_zone","jn_biomes_relief"]}
function switch:border/start {after:180,last:20}

gamerule minecraft:natural_health_regeneration false
gamerule minecraft:fall_damage false

function switch:modes/protect_the_king/translations/start
execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s

scoreboard players set #remaining_time switch.data 901
scoreboard players set #protect_the_king_seconds switch.data -1
scoreboard players set #protect_the_king_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard players set #cut_clean switch.data 1
function switch:modes/_common/recap/start/kills
scoreboard objectives setdisplay list switch.health

# Choix des rôles + give d'items
team add switch.temp.red_king {"text":"[Red King]","color":"#8F172B"}
team modify switch.temp.red_king color dark_red
team modify switch.temp.red_king prefix ["",{"text": "聕","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
team add switch.temp.blue_king {"text":"[Blue King]","color":"#2A35C9"}
team modify switch.temp.blue_king color dark_blue
team modify switch.temp.blue_king prefix ["",{"text": "聖","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
team add switch.temp.green_king {"text":"[Green King]","color":"#1FA83C"}
team modify switch.temp.green_king color dark_green
team modify switch.temp.green_king prefix ["",{"text": "聗","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
team add switch.temp.yellow_king {"text":"[Yellow King]","color":"#FFA600"}
team modify switch.temp.yellow_king color gold
team modify switch.temp.yellow_king prefix ["",{"text": "聘","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
function switch:modes/_common/setup_teams_red_blue {team:"temp"}
function switch:modes/_common/setup_teams_green_yellow {team:"temp"}
data modify storage switch:temp king_game set value {teams:2}
execute if data storage switch:main {current_variant:"3_teams"} run data modify storage switch:temp king_game.teams set value 3
execute if data storage switch:main {current_variant:"4_teams"} run data modify storage switch:temp king_game.teams set value 4
scoreboard players set #next_role switch.data 0
execute as @a[tag=!detached,sort=random] at @s run function switch:modes/protect_the_king/roles with storage switch:temp king_game
function switch:modes/protect_the_king/better_tp
tp @a[tag=!detached,team=switch.temp.red] @p[team=switch.temp.red_king]
tp @a[tag=!detached,team=switch.temp.blue] @p[team=switch.temp.blue_king]
tp @a[tag=!detached,team=switch.temp.green] @p[team=switch.temp.green_king]
tp @a[tag=!detached,team=switch.temp.yellow] @p[team=switch.temp.yellow_king]
execute as @a[tag=!detached] at @s run function switch:modes/protect_the_king/give_items

# Une bossbar par roi
execute store result score #red_king switch.data if entity @a[tag=!detached,team=switch.temp.red_king]
execute store result score #blue_king switch.data if entity @a[tag=!detached,team=switch.temp.blue_king]
execute store result score #green_king switch.data if entity @a[tag=!detached,team=switch.temp.green_king]
execute store result score #yellow_king switch.data if entity @a[tag=!detached,team=switch.temp.yellow_king]
execute if score #red_king switch.data matches 1 run function switch:modes/protect_the_king/add_bossbar {"team": "red", "name": "Red King", "fr": "rouge", "color": "#FF3347"}
execute if score #blue_king switch.data matches 1 run function switch:modes/protect_the_king/add_bossbar {"team": "blue", "name": "Blue King", "fr": "bleu", "color": "#2E9BFF"}
execute if score #green_king switch.data matches 1 run function switch:modes/protect_the_king/add_bossbar {"team": "green", "name": "Green King", "fr": "vert", "color": "#2EFF8B"}
execute if score #yellow_king switch.data matches 1 run function switch:modes/protect_the_king/add_bossbar {"team": "yellow", "name": "Yellow King", "fr": "jaune", "color": "#FFE60A"}

