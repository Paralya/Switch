
#> switch:community/wins/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #wins switch.community
function switch:community/format

bossbar set switch:community/wins/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Victoires ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.wins","storage":"switch:community","interpret":true}]
bossbar set switch:community/wins/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Victories ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.wins","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/wins/fr value run scoreboard players get #wins switch.community
execute store result bossbar switch:community/wins/en value run scoreboard players get #wins switch.community
bossbar set switch:community/wins/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/wins/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/wins/fr visible true
bossbar set switch:community/wins/en visible true

