
#> switch:community/winners/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #winners switch.community
function switch:community/format

bossbar set switch:community/winners/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Gagnants différents ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.winners","storage":"switch:community","interpret":true}]
bossbar set switch:community/winners/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Different winners ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.winners","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/winners/fr value run scoreboard players get #winners switch.community
execute store result bossbar switch:community/winners/en value run scoreboard players get #winners switch.community
bossbar set switch:community/winners/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/winners/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/winners/fr visible true
bossbar set switch:community/winners/en visible true

