
#> switch:competitive/stalls/groups/next
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/groups/build
#			switch:competitive/stalls/groups/next
#

execute unless data storage switch:competitive temp.places[0] run return 0
data modify storage switch:competitive temp.card set from storage switch:competitive temp.places[0]

data modify storage switch:competitive temp.card merge from storage switch:competitive temp.left[0]
execute if score #sign_lang switch.competitive matches 0 run data modify storage switch:competitive temp.card.words set from storage switch:competitive temp.card.fr
execute if score #sign_lang switch.competitive matches 1 run data modify storage switch:competitive temp.card.words set from storage switch:competitive temp.card.en
execute if score #size switch.competitive matches 1 run function switch:competitive/stalls/groups/show_player with storage switch:competitive temp.card

# The longer the name, the smaller its letters
execute store result score #fit switch.competitive run data get storage switch:competitive temp.card.fit
execute store result score #letters switch.competitive run data get storage switch:competitive temp.card.words
scoreboard players operation #fit switch.competitive /= #letters switch.competitive
scoreboard players operation #fit switch.competitive < #600 switch.data
execute store result storage switch:competitive temp.card.letters double 0.001 run scoreboard players get #fit switch.competitive
function switch:competitive/stalls/groups/add with storage switch:competitive temp.card

data remove storage switch:competitive temp.places[0]
data remove storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.left[0] run function switch:competitive/stalls/groups/next

