
#> switch:modes/pitchout/death
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/pitchout/joined
#			switch:modes/pitchout/tick [ as @a[tag=!detached,gamemode=!spectator,scores={switch.alive=1..,switch.temp.cooldown=..0},predicate=switch:touches_water,sort=random] ]
#			string in switch:modes/pitchout/tick
#

function switch:modes/pitchout/translations/death

scoreboard players remove @s switch.alive 1
execute if entity @s[scores={switch.alive=1..}] if data storage switch:main {map:"pitchout_1"} run function switch:modes/pitchout/map_1/tp_give
execute if entity @s[scores={switch.alive=1..}] if data storage switch:main {map:"pitchout_halloween"} run function switch:modes/pitchout/map_halloween/tp_give

function switch:modes/pitchout/advancements/on_death

function switch:modes/_common/death_spectator_lives

