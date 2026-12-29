
#> switch:community/hours/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #hours switch.community
function switch:community/format

bossbar set switch:community/hours/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Heures de jeu ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.hours","storage":"switch:community","interpret":true}]
bossbar set switch:community/hours/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Hours played ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.hours","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/hours/fr value run scoreboard players get #hours switch.community
execute store result bossbar switch:community/hours/en value run scoreboard players get #hours switch.community
bossbar set switch:community/hours/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/hours/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/hours/fr visible true
bossbar set switch:community/hours/en visible true

