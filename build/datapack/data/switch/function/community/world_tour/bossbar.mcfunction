
#> switch:community/world_tour/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #world_tour switch.community
function switch:community/format

bossbar set switch:community/world_tour/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Chaque mini-jeu joué ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.world_tour","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
bossbar set switch:community/world_tour/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Each game played ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.world_tour","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
execute store result bossbar switch:community/world_tour/fr value run scoreboard players get #world_tour switch.community
execute store result bossbar switch:community/world_tour/en value run scoreboard players get #world_tour switch.community
bossbar set switch:community/world_tour/fr players @a[scores={switch.lang=0}]
bossbar set switch:community/world_tour/en players @a[scores={switch.lang=1}]
bossbar set switch:community/world_tour/fr visible true
bossbar set switch:community/world_tour/en visible true

