
#> switch:modes/gay_shooter/joined
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/gay_shooter/calls/joined
#

# Un shooter déjà mort reste spectateur
execute if entity @s[team=switch.temp.shooters,scores={switch.alive=0}] run return run gamemode spectator @s

# Toute autre personne qui join devient un gay, même partie en spectateur pendant le vote ou la cinématique
team join switch.temp.gays @s
execute if score #process_end switch.data matches 0 run gamemode adventure @s
function switch:modes/gay_shooter/death

