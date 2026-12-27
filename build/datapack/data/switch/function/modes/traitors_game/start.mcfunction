
#> switch:modes/traitors_game/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/traitors_game/calls/start
#

execute as @a[tag=!detached] run gamemode survival @s
scoreboard players set @a[tag=!detached] switch.alive 1
effect give @a[tag=!detached] resistance 10 255 true
effect give @a[tag=!detached] regeneration 10 255 true
effect give @a[tag=!detached] weakness 10 255 true
function switch:utils/set_dynamic_time

## Placement de la map et des joueurs + give d'items
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"traitors_game", maps:["traitor_original","mushroom_plains","trials_run","hider_mansion","bancalvivor_s3","stardust_pvp_zone","la_fromagerie"]}

function switch:modes/_common/standard_combat_rules

gamerule minecraft:fall_damage false
gamerule minecraft:locator_bar false
function switch:modes/traitors_game/translations/start
execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s

scoreboard players set #remaining_time switch.data 1206
scoreboard players set #traitors_game_seconds switch.data -6
scoreboard players set #traitors_game_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard players set #cut_clean switch.data 1

scoreboard objectives add switch.temp.role dummy
scoreboard objectives add switch.temp.cooldown dummy
scoreboard objectives add switch.temp.announced dummy
scoreboard objectives add switch.temp.sidebar dummy {"text":"Remaining Roles","color":"#FFA600"}
scoreboard objectives add switch.temp.killed_ninja dummy
scoreboard objectives add switch.temp.killer dummy
scoreboard objectives add switch.temp.kills playerKillCount
scoreboard objectives setdisplay sidebar switch.temp.sidebar

team add switch.temp.inspector {"text":"[Inspector]","color":"#2EFF8B"}
team modify switch.temp.inspector color green
team modify switch.temp.inspector prefix ["",{"text": "聚","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]

team add switch.temp.sidebar.5 {"text":"[Sidebar 5]"}
team add switch.temp.sidebar.4 {"text":"[Sidebar 4]"}
team add switch.temp.sidebar.3 {"text":"[Sidebar 3]"}
team add switch.temp.sidebar.2 {"text":"[Sidebar 2]"}
team add switch.temp.sidebar.1 {"text":"[Sidebar 1]"}
team add switch.temp.sidebar.0 {"text":"[Sidebar 0]"}
team modify switch.temp.sidebar.5 suffix [{"text":"Inspector: ","color":"#2EFF8B"},{"text":"1","color":"#FFE60A"}]
team modify switch.temp.sidebar.4 suffix [{"text":"Ninja: ","color":"#2EFF8B"},{"text":"0","color":"#FFE60A"}]
team modify switch.temp.sidebar.3 suffix [{"text":"Innocent: ","color":"#2EFF8B"},{"text":"0","color":"#FFE60A"}]
team modify switch.temp.sidebar.2 suffix [{"text":"Traitor: ","color":"#FF3347"},{"text":"0","color":"#FFE60A"}]
team modify switch.temp.sidebar.1 suffix [{"text":"Big Traitor: ","color":"#8F172B"},{"text":"0","color":"#FFE60A"}]
team modify switch.temp.sidebar.0 suffix [{"text":"Floupy: ","color":"#FFA600"},{"text":"0","color":"#FFE60A"}]
team modify switch.temp.sidebar.5 color green
team modify switch.temp.sidebar.4 color green
team modify switch.temp.sidebar.3 color green
team modify switch.temp.sidebar.2 color red
team modify switch.temp.sidebar.1 color dark_red
team modify switch.temp.sidebar.0 color gold
team join switch.temp.sidebar.5 §5
team join switch.temp.sidebar.4 §4
team join switch.temp.sidebar.3 §3
team join switch.temp.sidebar.2 §2
team join switch.temp.sidebar.1 §1
team join switch.temp.sidebar.0 §0
scoreboard players set §5 switch.temp.sidebar 5
scoreboard players set §4 switch.temp.sidebar 4
scoreboard players set §3 switch.temp.sidebar 3
scoreboard players set §2 switch.temp.sidebar 2
scoreboard players set §1 switch.temp.sidebar 1
scoreboard players set §0 switch.temp.sidebar 0
scoreboard players display numberformat §5 switch.temp.sidebar blank
scoreboard players display numberformat §4 switch.temp.sidebar blank
scoreboard players display numberformat §3 switch.temp.sidebar blank
scoreboard players display numberformat §2 switch.temp.sidebar blank
scoreboard players display numberformat §1 switch.temp.sidebar blank
scoreboard players display numberformat §0 switch.temp.sidebar blank

## Scenarios
# Get new players and players count
scoreboard players add @a[tag=!detached] switch.stats.played.traitors_game 0
execute store result score #starting_count switch.data if entity @a[tag=!detached]
execute store result score #new_players switch.data if entity @a[tag=!detached,scores={switch.stats.played.traitors_game=0}]
# Traitors, affichage des scénarios supplémentaires en début de partie :
# - Détraqué : Innocent solitaire (ça peut être le ninja) (role = 8)
# - Floupy : Voleur (annule la deuxième vie du ninja) (role = 7)
# - Silencieux : n'importe qui peut avoir (1st kill non affiché).
scoreboard players set #sc_solitaire switch.data 0
scoreboard players set #sc_floupy switch.data 0
scoreboard players set #sc_silencieux switch.data 0
execute unless score #new_players switch.data matches 3.. if score #starting_count switch.data matches 8.. if predicate switch:chance/0.5 run scoreboard players set #sc_solitaire switch.data 1
execute unless score #new_players switch.data matches 3.. if score #starting_count switch.data matches 8.. if predicate switch:chance/0.5 run scoreboard players set #sc_floupy switch.data 1
execute unless score #new_players switch.data matches 3.. if predicate switch:chance/0.5 run scoreboard players set #sc_silencieux switch.data 1
scoreboard players set #has_scenarios switch.data 1
execute if score #sc_solitaire switch.data matches 0 if score #sc_floupy switch.data matches 0 if score #sc_silencieux switch.data matches 0 run scoreboard players set #has_scenarios switch.data 0

# Choix des rôles
data modify storage switch:temp article set value {inspector_fr:"l'",ninja_fr:"le ",inspector_en:"the ",ninja_en:"the "}
execute if score #starting_count switch.data matches 25.. run data modify storage switch:temp article set value {inspector_fr:"un ",ninja_fr:"un ",inspector_en:"an ",ninja_en:"a "}
scoreboard players set #next_role switch.data 0
scoreboard players set #next_player_id switch.data 0
execute as @a[tag=!detached] at @s run function switch:modes/traitors_game/give_items
execute as @a[tag=!detached,sort=random] at @s run function switch:modes/traitors_game/roles/main
function switch:modes/traitors_game/update_sidebar

