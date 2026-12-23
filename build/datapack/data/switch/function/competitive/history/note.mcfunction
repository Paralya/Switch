
#> switch:competitive/history/note
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/give_to
#			switch:competitive/objects/use_double
#			switch:competitive/objects/use_triple
#			switch:competitive/objects/use_boost_slot
#			switch:competitive/objects/use_halve_slot
#			switch:competitive/objects/use_immunity_slot
#			switch:competitive/objects/use_curse
#			switch:competitive/objects/use_theft_group
#			switch:competitive/objects/use_hex_group
#			switch:competitive/objects/use_blessing_group
#			switch:competitive/objects/coup/start
#			switch:competitive/auction/sale/write_deed
#

function switch:competitive/name
data modify storage switch:competitive temp.deed.name set from storage switch:competitive temp.name
execute store result storage switch:competitive temp.deed.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/history/read_color with storage switch:competitive temp.deed
data modify storage switch:competitive pending append from storage switch:competitive temp.deed

