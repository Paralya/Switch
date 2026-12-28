
#> switch:modes/protect_the_king/king_fallen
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

$scoreboard players set #$(team)_king switch.data 0
$bossbar remove switch.temp.$(team)_king
$function switch:modes/protect_the_king/translations/king_fallen {team:"$(team)",fr:"$(fr)",color:"$(color)"}
execute as @a[tag=!detached] at @s run playsound entity.wither.hurt ambient @s
$execute as @a[tag=!detached,gamemode=!spectator,team=switch.temp.$(team)] run function switch:utils/to_spectator

