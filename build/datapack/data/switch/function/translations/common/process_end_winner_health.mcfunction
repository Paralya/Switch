
#> switch:translations/common/process_end_winner_health
#
# @within	switch:modes/_common/process_end/winner_by_health
#

# French
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu ! Le vainqueur de la partie est "},{"selector":"@a[tag=!detached,gamemode=!spectator,gamemode=!creative]","color":"#FFE60A"},{"text":" avec "},["",{"nbt":"hearts.fr","storage":"switch:temp","interpret":true,"color":"#FFE60A"},{"nbt":"hearts.fr_unit","storage":"switch:temp","interpret":true}],{"text":" !"}]
execute if score #process_end switch.data matches 1 unless score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Temps écoulé ! Il n'y a eu aucun gagnant ;("}]

# English
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game! The winner of the game is "},{"selector":"@a[tag=!detached,gamemode=!spectator,gamemode=!creative]","color":"#FFE60A"},{"text":" with "},["",{"nbt":"hearts.en","storage":"switch:temp","interpret":true,"color":"#FFE60A"},{"nbt":"hearts.en_unit","storage":"switch:temp","interpret":true}],{"text":"!"}]
execute if score #process_end switch.data matches 1 unless score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Time up! There were no winners ;("}]

