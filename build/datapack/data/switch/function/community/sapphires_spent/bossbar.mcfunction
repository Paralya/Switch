
#> switch:community/sapphires_spent/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #sapphires_spent switch.community
function switch:community/format

bossbar set switch:community/sapphires_spent/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Saphirs dépensés ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.sapphires_spent","storage":"switch:community","interpret":true}]
bossbar set switch:community/sapphires_spent/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Sapphires spent ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.sapphires_spent","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/sapphires_spent/fr value run scoreboard players get #sapphires_spent switch.community
execute store result bossbar switch:community/sapphires_spent/en value run scoreboard players get #sapphires_spent switch.community
bossbar set switch:community/sapphires_spent/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/sapphires_spent/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/sapphires_spent/fr visible true
bossbar set switch:community/sapphires_spent/en visible true

