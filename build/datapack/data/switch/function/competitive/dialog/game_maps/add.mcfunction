
#> switch:competitive/dialog/game_maps/add
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/game_maps/main with storage switch:competitive temp.maps[0]
#			switch:competitive/dialog/game_maps/add with storage switch:competitive temp.maps[0]
#
# @args		label (unknown)
#			pool (unknown)
#			id (unknown)
#

execute store result storage switch:competitive temp.button.trigger int 1 run scoreboard players add #base switch.competitive 1
$data modify storage switch:competitive temp.button.label set value "$(label)"
data modify storage switch:competitive temp.button.mark set value '{text:"✅ ",color:"green"}'
$execute if data storage switch:competitive config.banned.$(pool).$(id) run data modify storage switch:competitive temp.button.mark set value '{text:"✘ ",color:"#FFB0B0"}'
function switch:competitive/dialog/game_maps/add_button with storage switch:competitive temp.button

data remove storage switch:competitive temp.maps[0]
execute if data storage switch:competitive temp.maps[0] run function switch:competitive/dialog/game_maps/add with storage switch:competitive temp.maps[0]

