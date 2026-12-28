
#> switch:modes/protect_the_king/add_bossbar
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/protect_the_king/start {"team": "red", "name": "Red King", "fr": "rouge", "color": "#FF3347"}
#			switch:modes/protect_the_king/start {"team": "blue", "name": "Blue King", "fr": "bleu", "color": "#2E9BFF"}
#			switch:modes/protect_the_king/start {"team": "green", "name": "Green King", "fr": "vert", "color": "#2EFF8B"}
#			switch:modes/protect_the_king/start {"team": "yellow", "name": "Yellow King", "fr": "jaune", "color": "#FFE60A"}
#
# @args		team (string)
#			name (string)
#

$bossbar add switch.temp.$(team)_king "$(name)"
$bossbar set switch.temp.$(team)_king color $(team)
$bossbar set switch.temp.$(team)_king max 40
$bossbar set switch.temp.$(team)_king value 40

