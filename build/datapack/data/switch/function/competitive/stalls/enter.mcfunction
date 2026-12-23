
#> switch:competitive/stalls/enter
#
# @executed	in switch:game & as @a[tag=!...,x=14,y=95,z=-2012,dx=42,dy=20,dz=25]
#
# @within	switch:competitive/stalls/tick [ in switch:game & as @a[tag=!...,x=14,y=95,z=-2012,dx=42,dy=20,dz=25] ]
#

# Bookshelf stops looking for hovered hitboxes on a tick when it finds none, as while the map loads
schedule function bs.interaction:on_event/process 1t
tag @s add switch.competitive.in_shop
attribute @s entity_interaction_range base set 7
execute unless score #state switch.competitive matches 2 run return 0
execute unless score @s switch.competitive.group matches 1.. run return 0
scoreboard players set @s switch.competitive.note 50
function switch:competitive/topaz/read
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Cliquez sur un stand pour acheter. Votre groupe possède ", "color": "#FFA600", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Click a stand to buy. Your group has ", "color": "#FFA600", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}

