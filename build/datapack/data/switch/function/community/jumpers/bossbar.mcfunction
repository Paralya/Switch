
#> switch:community/jumpers/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #jumpers switch.community
function switch:community/format

bossbar set switch:community/jumpers/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Joueurs à 5 jumps ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.jumpers","storage":"switch:community","interpret":true}]
bossbar set switch:community/jumpers/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: 5-jump players ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.jumpers","storage":"switch:community","interpret":true}]
execute store result bossbar switch:community/jumpers/fr value run scoreboard players get #jumpers switch.community
execute store result bossbar switch:community/jumpers/en value run scoreboard players get #jumpers switch.community
bossbar set switch:community/jumpers/fr players @a[scores={switch.lang=0},tag=!switch.prestige.seated]
bossbar set switch:community/jumpers/en players @a[scores={switch.lang=1},tag=!switch.prestige.seated]
bossbar set switch:community/jumpers/fr visible true
bossbar set switch:community/jumpers/en visible true

