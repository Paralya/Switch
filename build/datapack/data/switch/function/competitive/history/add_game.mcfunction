
#> switch:competitive/history/add_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.game
#			switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		fr (unknown)
#			en (unknown)
#

$data modify storage switch:competitive recap.fr.body append value {"type": "minecraft:plain_message", "width": 400, "contents": ["", {"text": "$(fr)", "color": "#FFA600", "bold": true}]}
$data modify storage switch:competitive recap.en.body append value {"type": "minecraft:plain_message", "width": 400, "contents": ["", {"text": "$(en)", "color": "#FFA600", "bold": true}]}
data remove storage switch:competitive temp.game

