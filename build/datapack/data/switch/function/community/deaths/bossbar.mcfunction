
#> switch:community/deaths/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #deaths switch.community
function switch:community/format

bossbar set switch:community/deaths/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Morts ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.deaths","storage":"switch:community","interpret":true}]
bossbar set switch:community/deaths/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Deaths ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.deaths","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/deaths/fr value run scoreboard players get #deaths switch.community
execute store result bossbar switch:community/deaths/en value run scoreboard players get #deaths switch.community
bossbar set switch:community/deaths/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/deaths/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/deaths/fr visible true
bossbar set switch:community/deaths/en visible true

