
#> switch:modes/infected/translations/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/infected/process_end
#

# French
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 0 run tellraw @a[scores={switch.lang=0},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Les renforts sont arrivés, victoires des "},{"text":"humains","color":"#FF8FD8"},{"text":" !"}]
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Tous les humains se sont fait infectés, victoire des "},{"text":"zombies","color":"#1FA83C"},{"text":" !"}]
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 2 run tellraw @a[scores={switch.lang=0},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin de partie, aucun des camps n'est sorti vainqueur car il n'y a plus aucun joueur en vie !"}]

# English
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 0 run tellraw @a[scores={switch.lang=1},tag=!detached] [{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Reinforcements have arrived, victories for "},{"text":"humans","color":"#FF8FD8"},{"text":"!"}]
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] [{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" All humans got infected, victory for "},{"text":"zombies","color":"#1FA83C"},{"text":"!"}]
execute if score #process_end switch.data matches 1 if score #game_state switch.data matches 2 run tellraw @a[scores={switch.lang=1},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Game over, neither side is the winner as there are no players left alive!"}]

