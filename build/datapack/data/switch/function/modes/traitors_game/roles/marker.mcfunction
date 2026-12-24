
#> switch:modes/traitors_game/roles/marker
#
# @executed	as @e[tag=switch.new]
#
# @within	switch:modes/traitors_game/roles/main [ as @e[tag=switch.new] ]
#

scoreboard players operation @s switch.id = #player_id switch.id
data modify entity @s data.name set from storage switch:temp profile.name
data modify entity @s Tags set from entity @p[tag=switch.temp] Tags
scoreboard players operation @s switch.temp.role = @p[tag=switch.temp] switch.temp.role
tag @s add switch.temp.player

