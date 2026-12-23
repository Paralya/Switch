
#> switch:competitive/vote/bar
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/tick [ as @a[tag=!detached] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Fin du vote dans ", "color": "#00E5FF", "extra": [{"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, "s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes"]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "The vote ends in ", "color": "#00E5FF", "extra": [{"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, "s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes"]}

