
#> switch:competitive/vote/bar_chosen
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/bar with storage switch:competitive temp
#
# @args		index (unknown)
#

$execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Fin du vote dans ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes   ", "Votre vote : ", {"nbt": "selections[$(index)].display_name_fr", "storage": "switch:main", "interpret": true}]
$execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The vote ends in ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes   ", "Your vote: ", {"nbt": "selections[$(index)].display_name_en", "storage": "switch:main", "interpret": true}]

