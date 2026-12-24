
#> switch:modes/capture_the_flag/roles/marker
#
# @executed	as @e[tag=switch.new]
#
# @within	switch:modes/capture_the_flag/roles/main [ as @e[tag=switch.new] ]
#

scoreboard players operation @s switch.id = #player_id switch.id
data modify entity @s data.name set from storage switch:temp profile.name
tag @s add switch.temp.player
tag @s remove switch.new

