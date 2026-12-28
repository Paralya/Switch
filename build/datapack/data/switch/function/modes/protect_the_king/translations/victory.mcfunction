
#> switch:modes/protect_the_king/translations/victory
#
# @within	switch:modes/protect_the_king/victory {team:"$(team)",fr:"$(fr)",color:"$(color)"}
#
# @args		fr (string)
#			color (string)
#			team (string)
#

# French
$tellraw @a[scores={switch.lang=0},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Fin de partie, victoire des "},{"text":"$(fr)s","color":"$(color)"},{"text":" ! GG à "},{"selector":"@a[tag=!detached,team=switch.temp.$(team)_king]"},{"text":", "},{"selector":"@a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)]"}]

# English
$tellraw @a[scores={switch.lang=1},tag=!detached] ["\n",{"nbt":"Paralya","storage":"switch:main","interpret":true},{"text":" Game over, victory for "},{"text":"$(team)","color":"$(color)"},{"text":" team! GG to "},{"selector":"@a[tag=!detached,team=switch.temp.$(team)_king]"},{"text":", "},{"selector":"@a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)]"}]

