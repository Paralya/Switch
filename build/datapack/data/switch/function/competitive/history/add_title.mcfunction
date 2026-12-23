
#> switch:competitive/history/add_title
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/history/open_game with storage switch:competitive temp.title
#			switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		number (unknown)
#			fr (unknown)
#			en (unknown)
#

$data modify storage switch:competitive history append value {key:"game",fr:"Partie $(number) : $(fr)",en:"Game $(number): $(en)"}

