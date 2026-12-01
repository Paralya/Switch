
#> switch:community/ratings/bossbar
#
# @within	switch:community/second
#

scoreboard players operation #value switch.community = #ratings switch.community
function switch:community/format

bossbar set switch:community/ratings/fr name [{"text":"★ ","color":"#FFA600"},{"text":"Objectif communautaire : Notes données ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.ratings","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
bossbar set switch:community/ratings/en name [{"text":"★ ","color":"#FFA600"},{"text":"Community goal: Ratings given ","color":"#E4ECF7"},{"nbt":"number","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.ratings","storage":"switch:community","interpret":true,"color":"#AEBBD0"}]
execute store result bossbar switch:community/ratings/fr value run scoreboard players get #ratings switch.community
execute store result bossbar switch:community/ratings/en value run scoreboard players get #ratings switch.community
bossbar set switch:community/ratings/fr players @a[scores={switch.lang=0}]
bossbar set switch:community/ratings/en players @a[scores={switch.lang=1}]
bossbar set switch:community/ratings/fr visible true
bossbar set switch:community/ratings/en visible true

