
#> switch:community/online_record/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #online_record switch.community
function switch:community/format

bossbar set switch:community/online_record/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Record de connectés ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.online_record","storage":"switch:community","interpret":true}]
bossbar set switch:community/online_record/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Online record ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.online_record","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/online_record/fr value run scoreboard players get #online_record switch.community
execute store result bossbar switch:community/online_record/en value run scoreboard players get #online_record switch.community
bossbar set switch:community/online_record/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/online_record/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/online_record/fr visible true
bossbar set switch:community/online_record/en visible true

