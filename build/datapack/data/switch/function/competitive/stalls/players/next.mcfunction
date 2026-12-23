
#> switch:competitive/stalls/players/next
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/players/build
#			switch:competitive/stalls/players/next
#

execute unless data storage switch:competitive temp.places[0] run return 0
data modify storage switch:competitive temp.card set from storage switch:competitive temp.places[0]
data modify storage switch:competitive temp.card merge from storage switch:competitive temp.left[0]
execute if score #sign_lang switch.competitive matches 0 run data modify storage switch:competitive temp.card.wanted set value "RECHERCHÉ"
execute if score #sign_lang switch.competitive matches 1 run data modify storage switch:competitive temp.card.wanted set value "WANTED"
function switch:competitive/stalls/players/add with storage switch:competitive temp.card

data remove storage switch:competitive temp.places[0]
data remove storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.left[0] run function switch:competitive/stalls/players/next

