
#> switch:competitive/auction/bids/hud_leading
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/bids/hud
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Votre groupe mène avec ", "color": "#2EFF8B", "extra": [{"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, "   Il lui reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Your group leads with ", "color": "#2EFF8B", "extra": [{"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, "   It has ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left"]}

