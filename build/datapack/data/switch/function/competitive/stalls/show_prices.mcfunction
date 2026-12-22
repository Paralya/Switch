
#> switch:competitive/stalls/show_prices
#
# @within	switch:competitive/shop/prices/fall
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost_slot
#			switch:competitive/shop/halve_slot
#			switch:competitive/shop/curse
#

data modify entity @e[type=text_display,tag=switch.competitive.stall.double,limit=1] text set value ["", {"text": "Double vote", "color": "#8CF03C", "bold": true}, "\n", {"score": {"name": "#price_double", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]
data modify entity @e[type=text_display,tag=switch.competitive.stall.triple,limit=1] text set value ["", {"text": "Triple vote", "color": "#8CF03C", "bold": true}, "\n", {"score": {"name": "#price_triple", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]
data modify entity @e[type=text_display,tag=switch.competitive.stall.curse,limit=1] text set value ["", {"text": "Vote négatif", "color": "#FF4D5E", "bold": true}, "\n", {"score": {"name": "#price_curse", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]
data modify entity @e[type=text_display,tag=switch.competitive.stall.boost,limit=1] text set value ["", {"text": "Votes d'un jeu x2", "color": "#FF9A3C", "bold": true}, "\n", {"score": {"name": "#price_boost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]
data modify entity @e[type=text_display,tag=switch.competitive.stall.halve,limit=1] text set value ["", {"text": "Votes d'un jeu / 2", "color": "#B56BFF", "bold": true}, "\n", {"score": {"name": "#price_halve", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]

