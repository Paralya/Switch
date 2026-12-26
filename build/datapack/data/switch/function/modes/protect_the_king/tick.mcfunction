
#> switch:modes/protect_the_king/tick
#
# @within	switch:modes/protect_the_king/calls/tick
#

scoreboard players add #protect_the_king_ticks switch.data 1

# Détection de la mort
function switch:utils/on_death_run_function {function:"switch:utils/classic_death"}

# Particules aux pieds des rois
execute at @a[tag=!detached,gamemode=!spectator,team=!switch.temp.red,team=!switch.temp.blue] run particle glow ~ ~ ~ 0.2 0 0.2 0 5

## Actualisation des bossbars
execute store result bossbar switch.temp.red_king value run scoreboard players get @p[gamemode=!spectator,team=switch.temp.red_king] switch.health
execute store result bossbar switch.temp.blue_king value run scoreboard players get @p[gamemode=!spectator,team=switch.temp.blue_king] switch.health

# Affichage des bossbars
bossbar set switch.temp.red_king players @a[tag=!detached]
bossbar set switch.temp.blue_king players @a[tag=!detached]

# Détection de fin de partie
execute if score #protect_the_king_seconds switch.data matches 1..900 run function switch:modes/protect_the_king/detect_end
execute if score #protect_the_king_seconds switch.data matches 901.. run function switch:modes/protect_the_king/process_end

