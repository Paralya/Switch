
#> switch:community/players/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #players switch.community
function switch:community/format

bossbar set switch:community/players/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Joueurs inscrits ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.players","storage":"switch:community","interpret":true}]
bossbar set switch:community/players/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Players ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.players","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/players/fr value run scoreboard players get #players switch.community
execute store result bossbar switch:community/players/en value run scoreboard players get #players switch.community
bossbar set switch:community/players/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/players/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/players/fr visible true
bossbar set switch:community/players/en visible true

