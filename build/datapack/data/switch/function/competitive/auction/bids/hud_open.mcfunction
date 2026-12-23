
#> switch:competitive/auction/bids/hud_open
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/bids/hud
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Clic droit pour miser", "color": "#FFA600", "extra": [{"text": "   Votre groupe possède ", "color": "#00E5FF"}, {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Right click to bid", "color": "#FFA600", "extra": [{"text": "   Your group has ", "color": "#00E5FF"}, {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}

