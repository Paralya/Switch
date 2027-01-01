
#> switch:modes/call_of_duty/translations/match_end
#
# @within	switch:modes/call_of_duty/match_end
#

# French
execute if entity @a[tag=switch.winner] unless score #cod_forfeit switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu avec une victoire de "},{"selector":"@a[tag=switch.winner]"},{"text":" !"}]
execute if entity @a[tag=switch.winner] if score #cod_forfeit switch.data matches 1 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu, victoire par forfait de "},{"selector":"@a[tag=switch.winner]"},{"text":" !"}]
execute unless entity @a[tag=switch.winner] run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin du mini-jeu ! Désolé mais il y a égalité !"}]

# English
execute if entity @a[tag=switch.winner] unless score #cod_forfeit switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game with a victory of "},{"selector":"@a[tag=switch.winner]"},{"text":"!"}]
execute if entity @a[tag=switch.winner] if score #cod_forfeit switch.data matches 1 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game, won by forfeit by "},{"selector":"@a[tag=switch.winner]"},{"text":"!"}]
execute unless entity @a[tag=switch.winner] run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" End of mini-game! Sorry, but it's a tie!"}]

