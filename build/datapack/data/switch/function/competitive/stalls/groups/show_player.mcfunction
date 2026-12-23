
#> switch:competitive/stalls/groups/show_player
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/groups/next with storage switch:competitive temp.card
#
# @args		words (unknown)
#

$data modify storage switch:competitive temp.card.item set value {id:"minecraft:player_head",components:{"minecraft:profile":{name:"$(words)"}}}
data modify storage switch:competitive temp.card.size set from storage switch:competitive temp.card.head

