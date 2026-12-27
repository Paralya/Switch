
#> switch:modes/spectres_game/roles/marker
#
# @executed	as @e[tag=switch.new]
#
# @within	switch:modes/spectres_game/roles/main [ as @e[tag=switch.new] ]
#

scoreboard players operation @s switch.id = #player_id switch.id
data modify entity @s data.name set from storage switch:temp profile.name
data modify entity @s Tags set from entity @p[tag=switch.temp] Tags
execute if entity @p[tag=switch.temp,team=switch.temp.spectre] run scoreboard players set @s switch.alive 1
execute if entity @p[tag=switch.temp,team=switch.temp.visible] run scoreboard players set @s switch.alive 2
execute if entity @p[tag=switch.temp,scores={switch.temp.spectror=1}] run scoreboard players set @s switch.alive 3
tag @s add switch.temp.player

# Whoever dies as they land, before /death/detect moves the markers, is sent back to this one
tp @s @p[tag=switch.temp]

