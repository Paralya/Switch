
#> switch:modes/thunder_spear/translations/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/thunder_spear/process_end
#

# French
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu ! Le vainqueur de la partie est "},{"selector":"@a[tag=!detached,tag=switch.winner]","color":"#FFE60A"},{"text":" avec un total de "},{"score":{"name":"#max","objective":"switch.data"},"color":"#FFE60A"},{"text":" kills !"}]
execute if score #process_end switch.data matches 1 unless score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu avec une égalité entre "},{"selector":"@a[tag=!detached,tag=switch.winner]","color":"#FFE60A"},{"text":" avec un total de "},{"score":{"name":"#max","objective":"switch.data"},"color":"#FFE60A"},{"text":" kills !"}]

# English
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game! The winner of the game is "},{"selector":"@a[tag=!detached,tag=switch.winner]","color":"#FFE60A"},{"text":" with a total of "},{"score":{"name":"#max","objective":"switch.data"},"color":"#FFE60A"},{"text":" kills!"}]
execute if score #process_end switch.data matches 1 unless score #remaining_players switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game with a tie between "},{"selector":"@a[tag=!detached,tag=switch.winner]","color":"#FFE60A"},{"text":" with a total of "},{"score":{"name":"#max","objective":"switch.data"},"color":"#FFE60A"},{"text":" kills!"}]

