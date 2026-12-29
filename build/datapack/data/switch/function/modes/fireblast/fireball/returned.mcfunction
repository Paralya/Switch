
#> switch:modes/fireblast/fireball/returned
#
# @executed	as @e[type=fireball]
#
# @within	switch:modes/fireblast/tick [ as @e[type=fireball] ]
#

scoreboard players operation #player_id switch.id = @s switch.id
execute on origin unless score @s switch.id = #player_id switch.id run advancement grant @s only switch:visible/93

