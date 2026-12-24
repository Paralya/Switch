
#> switch:competitive/history/open_game
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/points/open_game with storage switch:competitive
#
# @args		last (unknown)
#

$data modify storage switch:competitive temp.played set from storage switch:competitive entries[{key:"$(last)"}]
execute store result storage switch:competitive temp.title.number int 1 run scoreboard players get #game switch.competitive
data modify storage switch:competitive temp.title.fr set from storage switch:competitive temp.played.display_name_fr.text
data modify storage switch:competitive temp.title.en set from storage switch:competitive temp.played.display_name_en.text
function switch:competitive/history/add_title with storage switch:competitive temp.title
data modify storage switch:competitive history append from storage switch:competitive pending[]
data modify storage switch:competitive pending set value []

