
#> switch:competitive/board/build
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/group/remove_by_host
#			switch:competitive/group/add_by_host
#			switch:competitive/open
#			switch:competitive/intermission
#			switch:competitive/finish
#			switch:competitive/results
#			switch:competitive/objects/use_theft_group
#			switch:competitive/objects/use_hex_group
#			switch:competitive/objects/use_blessing_group
#

function switch:competitive/board/clear
execute in switch:game run function switch:competitive/board/header
scoreboard players set @a switch.competitive.place 0
execute if score #state switch.competitive matches 1 run return 0
function switch:competitive/board/rank
execute if score #hidden switch.competitive matches 1 run return 0

execute if score #row switch.competitive matches ..8 in switch:game run return run function switch:competitive/board/draw_8
execute if score #row switch.competitive matches ..16 in switch:game run return run function switch:competitive/board/draw_16
execute if score #row switch.competitive matches ..24 in switch:game run return run function switch:competitive/board/draw_24

