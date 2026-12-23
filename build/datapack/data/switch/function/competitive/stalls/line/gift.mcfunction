
#> switch:competitive/stalls/line/gift
#
# @executed	as @a[tag=!detached,scores={switch.competitive.looked_at=1..}]
#
# @within	switch:competitive/stalls/line/main
#

execute if score #hidden switch.competitive matches 1 run return run function switch:competitive/stalls/line/frozen
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Donner des Topaz ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à un autre groupe"]}, {"text": "   Encore ", "color": "#D5DCE6"}, {"score": {"name": "#gift", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, {"text": " à donner", "color": "#D5DCE6"}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "Give Topaz ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " to another group"]}, {"text": "   ", "color": "#D5DCE6"}, {"score": {"name": "#gift", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, {"text": " left to give", "color": "#D5DCE6"}]

