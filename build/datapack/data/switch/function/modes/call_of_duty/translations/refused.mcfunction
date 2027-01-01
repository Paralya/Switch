
#> switch:modes/call_of_duty/translations/refused
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/call_of_duty/start
#

# French
tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" La partie n'a pas pu démarrer, on passe au vote suivant.","color":"#FF3347"}]

# English
tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" The game could not start, on to the next vote.","color":"#FF3347"}]

