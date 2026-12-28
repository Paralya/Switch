
#> switch:modes/protect_the_king/victory
#
# @within	switch:modes/protect_the_king/detect_end {"team": "red", "name": "Red King", "fr": "rouge", "color": "#FF3347"}
#			switch:modes/protect_the_king/detect_end {"team": "blue", "name": "Blue King", "fr": "bleu", "color": "#2E9BFF"}
#			switch:modes/protect_the_king/detect_end {"team": "green", "name": "Green King", "fr": "vert", "color": "#2EFF8B"}
#			switch:modes/protect_the_king/detect_end {"team": "yellow", "name": "Yellow King", "fr": "jaune", "color": "#FFE60A"}
#
# @args		team (string)
#			fr (string)
#			color (string)
#

$function switch:modes/protect_the_king/translations/victory {team:"$(team)",fr:"$(fr)",color:"$(color)"}
$execute as @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)_king] at @s run function switch:engine/add_win
$execute as @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)] at @s run function switch:engine/add_win

# Advancements: the king is the last survivor, and nobody of the team died
execute if score #test_mode switch.data matches 1 run return 0
$execute unless entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.red] unless entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.blue] unless entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.green] unless entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.yellow] run advancement grant @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)_king] only switch:visible/14
$execute unless entity @a[tag=!detached,gamemode=spectator,team=switch.temp.$(team)] run advancement grant @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)_king] only switch:visible/65
$execute unless entity @a[tag=!detached,gamemode=spectator,team=switch.temp.$(team)] run advancement grant @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)] only switch:visible/65

