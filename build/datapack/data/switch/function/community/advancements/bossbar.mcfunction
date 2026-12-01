
#> switch:community/advancements/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #advancements switch.community
function switch:community/format

bossbar set switch:community/advancements/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Succès débloqués ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.advancements","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
bossbar set switch:community/advancements/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Advancements ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.advancements","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
execute store result bossbar switch:community/advancements/fr value run scoreboard players get #advancements switch.community
execute store result bossbar switch:community/advancements/en value run scoreboard players get #advancements switch.community
bossbar set switch:community/advancements/fr players @a[scores={switch.lang=0}]
bossbar set switch:community/advancements/en players @a[scores={switch.lang=1}]
bossbar set switch:community/advancements/fr visible true
bossbar set switch:community/advancements/en visible true

