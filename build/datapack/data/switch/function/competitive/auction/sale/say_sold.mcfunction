
#> switch:competitive/auction/sale/say_sold
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/sale/hit [ as @a[tag=!detached] ]
#

title @s times 1 60 14
execute if score @s switch.lang matches 0 run title @s subtitle ["", {"nbt": "auction.leader.label_fr", "storage": "switch:competitive", "interpret": true}, {"text": " pour ", "color": "#D5DCE6"}, {"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
execute if score @s switch.lang matches 1 run title @s subtitle ["", {"nbt": "auction.leader.label_en", "storage": "switch:competitive", "interpret": true}, {"text": " for ", "color": "#D5DCE6"}, {"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
execute if score @s switch.lang matches 0 run title @s title {"text": "ADJUGÉ !", "color": "#FFA600", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "SOLD!", "color": "#FFA600", "bold": true}

