
#> switch:modes/protect_the_king/translations/king_fallen
#
# @within	switch:modes/protect_the_king/king_fallen {team:"$(team)",fr:"$(fr)",color:"$(color)"}
#
# @args		fr (string)
#			color (string)
#			team (string)
#

# French
$tellraw @a[scores={switch.lang=0},tag=!detached] [{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Le "},{"text":"roi $(fr)","color":"$(color)"},{"text":" est tombé, toute son équipe est éliminée !"}]

# English
$tellraw @a[scores={switch.lang=1},tag=!detached] [{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" The "},{"text":"$(team) king","color":"$(color)"},{"text":" has fallen, their whole team is out!"}]

