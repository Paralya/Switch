
#> switch:modes/spectres_game/translations/time_up
#
# @within	switch:modes/spectres_game/time_up
#

# French
tellraw @a[scores={switch.lang=0},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Temps écoulé ! Survivants : "},{"score":{"name":"#visibles_alive","objective":"switch.data"},"color":"#2EFF8B"},{"text":" visibles","color":"#2EFF8B"},{"text":" contre "},{"score":{"name":"#spectres_alive","objective":"switch.data"},"color":"#FFE60A"},{"text":" spectres","color":"#FFE60A"}]

# English
tellraw @a[scores={switch.lang=1},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Time up! Survivors: "},{"score":{"name":"#visibles_alive","objective":"switch.data"},"color":"#2EFF8B"},{"text":" visibles","color":"#2EFF8B"},{"text":" against "},{"score":{"name":"#spectres_alive","objective":"switch.data"},"color":"#FFE60A"},{"text":" spectres","color":"#FFE60A"}]

