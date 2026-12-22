
#> switch:competitive/vote/bar_none
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/bar
#

execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Fin du vote dans ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes   ", {"text": "Cliquez sur un jeu dans le chat", "color": "#FFA600"}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The vote ends in ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s   ", {"score": {"name": "#vote_count", "objective": "switch.data"}, "color": "#FFE60A"}, "/", {"score": {"name": "#player_count", "objective": "switch.data"}, "color": "#FFE60A"}, " votes   ", {"text": "Click a game in the chat", "color": "#FFA600"}]

