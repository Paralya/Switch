
#> switch:player/translations/easter_egg
#
# @within	switch:player/easter_egg
#

# French
execute if score #new_egg switch.data matches 0 run tellraw @s[scores={switch.lang=0}] {"text":"Tu as déjà trouvé cet easter egg !","color":"#FF3347"}
tellraw @s[scores={switch.lang=0,switch.lobby_easter_egg_counter=1}] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Tu as trouvé un easter egg sur 8 !","color":"#2EFF8B"}]
tellraw @s[scores={switch.lang=0,switch.lobby_easter_egg_counter=2..}] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Tu as trouvé ","color":"#2EFF8B"},{"score":{"name":"@s","objective":"switch.lobby_easter_egg_counter"},"color":"#FFA600"},{"text":" easter eggs sur 8 !","color":"#2EFF8B"}]

# English
execute if score #new_egg switch.data matches 0 run tellraw @s[scores={switch.lang=1}] {"text":"You have already found this easter egg!","color":"#FF3347"}
tellraw @s[scores={switch.lang=1,switch.lobby_easter_egg_counter=1}] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" You have found one easter egg out of 8!","color":"#2EFF8B"}]
tellraw @s[scores={switch.lang=1,switch.lobby_easter_egg_counter=2..}] ["",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" You have found ","color":"#2EFF8B"},{"score":{"name":"@s","objective":"switch.lobby_easter_egg_counter"},"color":"#FFA600"},{"text":" easter eggs out of 8!","color":"#2EFF8B"}]

