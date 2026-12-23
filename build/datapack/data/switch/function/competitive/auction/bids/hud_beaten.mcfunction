
#> switch:competitive/auction/bids/hud_beaten
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/bids/hud
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Votre groupe possède ", "color": "#D5DCE6", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, ", il ne peut plus suivre"]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Your group has ", "color": "#D5DCE6", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, ", it cannot follow"]}

