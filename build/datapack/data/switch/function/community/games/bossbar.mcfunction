
#> switch:community/games/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #games switch.community
function switch:community/format

bossbar set switch:community/games/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Parties jouées ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.games","storage":"switch:community","interpret":true}]
bossbar set switch:community/games/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Games played ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.games","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/games/fr value run scoreboard players get #games switch.community
execute store result bossbar switch:community/games/en value run scoreboard players get #games switch.community
bossbar set switch:community/games/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/games/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/games/fr visible true
bossbar set switch:community/games/en visible true

