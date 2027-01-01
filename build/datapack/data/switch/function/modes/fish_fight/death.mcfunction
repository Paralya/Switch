
#> switch:modes/fish_fight/death
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/fish_fight/joined
#			string in switch:modes/fish_fight/tick
#			switch:modes/fish_fight/tick [ as @a[tag=!detached,gamemode=survival,scores={switch.temp.deathCooldown=60..}] ]
#			switch:modes/fish_fight/tick [ as @a[gamemode=!spectator,scores={switch.alive=1..,switch.temp.cooldown=..0},predicate=switch:touches_water,sort=random] ]
#

function switch:modes/fish_fight/translations/death

scoreboard players remove @s switch.alive 1
execute if entity @s[scores={switch.alive=1..}] run function switch:modes/fish_fight/teams_tp/tp_give

function switch:modes/_common/death_spectator_lives


scoreboard players set @s switch.temp.deathCooldown 0

