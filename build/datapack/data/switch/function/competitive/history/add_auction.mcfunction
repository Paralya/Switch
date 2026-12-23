
#> switch:competitive/history/add_auction
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		name (unknown)
#			color (unknown)
#			fr (unknown)
#			target_color (unknown)
#			amount (unknown)
#			en (unknown)
#

$data modify storage switch:competitive recap.fr.body[-1].contents append value {"text": "\n", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, {"text": " $(name) ", "color": "$(color)"}, {"text": "remporte l'enchère "}, {"text": "$(fr)", "color": "$(target_color)"}, {"text": " pour $(amount)", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}
$data modify storage switch:competitive recap.en.body[-1].contents append value {"text": "\n", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, {"text": " $(name) ", "color": "$(color)"}, {"text": "wins the auction "}, {"text": "$(en)", "color": "$(target_color)"}, {"text": " for $(amount)", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}]}

