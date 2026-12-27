
#> switch:modes/spectres_game/roles/main
#
# @executed	as @r[tag=!detached,team=switch.temp.visible,scores={switch.alive=0}]
#
# @within	switch:modes/spectres_game/death/revive_visible
#			switch:modes/spectres_game/start [ as @a[tag=!detached] ]
#

tag @s add switch.temp
scoreboard players add @s switch.temp.spectror 0

# Linked marker for offline players
function switch:utils/read_profile
execute if score @s switch.temp.spectror matches 1 run data modify storage switch:main spectror set from storage switch:temp profile.name
summon marker 0 9 0 {Tags:["switch.temp.player","switch.new"]}
scoreboard players operation #player_id switch.id = @s switch.id
execute as @e[tag=switch.new] run function switch:modes/spectres_game/roles/marker

tag @s remove switch.temp

