
#> switch:modes/spectres_game/tick
#
# @within	switch:modes/spectres_game/calls/tick
#

scoreboard players add #spectres_game_ticks switch.data 1

execute as @a[tag=!detached,tag=switch.to_tp] run function switch:modes/_common/teleport_to_death
kill @e[type=item,nbt={Age:200s}]

function switch:utils/on_death_run_function {function:"switch:modes/spectres_game/death/player"}
execute if score #spectres_game_seconds switch.data matches 1..900 as @e[type=marker,tag=switch.temp.player,tag=!switch.player_dead] run function switch:modes/spectres_game/death/detect
execute if score #spectres_game_seconds switch.data matches 1..900 as @e[type=marker,tag=switch.player_dead] run function switch:modes/spectres_game/death/for_global

# Si un joueur casse la crying obsidienne, supprimer le bloc lâché avant qu'il soit ramassable (et reposable) puis exécuter une fonction
execute at @a[tag=!detached,scores={switch.temp.break_obsidian=1..}] as @e[type=item,distance=..16] if items entity @s contents crying_obsidian run kill @s
execute as @a[tag=!detached,scores={switch.temp.break_obsidian=1..}] run function switch:modes/spectres_game/obsidian_effect

# Obsidienne poulet (posée dès que le poulet touche le sol)
execute as @e[tag=switch.task_obsidian] at @s unless block ~ ~-1 ~ #minecraft:air run function switch:modes/spectres_game/place_obsidian_from_chicken

# Particules sur tous les spectres qui ne sneake pas pour tous les joueurs
execute at @a[tag=!detached,team=switch.temp.spectre,gamemode=!spectator,predicate=!switch:is_sneaking,predicate=!switch:in_air,predicate=switch:is_moving] run particle dolphin ~ ~ ~ 0.2 0 0.2 0 2 normal

# On enlève les particules d'absorption
execute as @a[tag=!detached,predicate=switch:has_visible_absorption] run function switch:modes/spectres_game/absorption

# Particules sur tous les spectres, pour les spectres
execute at @a[tag=!detached,gamemode=!spectator,team=switch.temp.spectre] run particle dust{color:[1.0,1.0,0.5],scale:1.0} ~ ~2.1 ~ 0.2 0 0.2 0 1 force @a[tag=!detached,team=switch.temp.spectre]

# Advancement
execute unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,team=switch.temp.spectre,scores={switch.temp.kills=3..}] only switch:visible/18

# Détection de fin de partie
execute if score #spectres_game_seconds switch.data matches 1..900 run function switch:modes/spectres_game/detect_end
execute if score #spectres_game_seconds switch.data matches 901.. run function switch:modes/spectres_game/process_end

