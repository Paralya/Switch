
#> switch:community/kills/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #kills switch.community
function switch:community/format

bossbar set switch:community/kills/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Kills ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.kills","storage":"switch:community","interpret":true}]
bossbar set switch:community/kills/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Kills ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.kills","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/kills/fr value run scoreboard players get #kills switch.community
execute store result bossbar switch:community/kills/en value run scoreboard players get #kills switch.community
bossbar set switch:community/kills/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/kills/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/kills/fr visible true
bossbar set switch:community/kills/en visible true

