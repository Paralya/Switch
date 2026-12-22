
#> switch:competitive/dialog/game_maps/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/show_maps
#

function switch:competitive/dialog/game_maps/texts with storage switch:competitive temp

data modify storage switch:competitive temp.maps set from storage switch:competitive temp.entry.maps
scoreboard players set #item switch.competitive 0
execute if data storage switch:competitive temp.maps[0] run function switch:competitive/dialog/game_maps/add with storage switch:competitive temp.maps[0]
function switch:competitive/dialog/show with storage switch:competitive

