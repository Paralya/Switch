
#> switch:competitive/objects/read_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_boost_slot with storage switch:competitive temp
#			switch:competitive/objects/use_halve_slot with storage switch:competitive temp
#			switch:competitive/objects/use_immunity_slot with storage switch:competitive temp
#
# @args		index (unknown)
#

$data modify storage switch:competitive temp.game set from storage switch:main selections[$(index)]
data modify storage switch:competitive temp.aimed set value {color:"yellow"}
data modify storage switch:competitive temp.aimed.fr set from storage switch:competitive temp.game.display_name_fr.text
data modify storage switch:competitive temp.aimed.en set from storage switch:competitive temp.game.display_name_en.text

