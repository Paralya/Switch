
#> switch:competitive/history/add_blessing
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		name (unknown)
#			color (unknown)
#

$data modify storage switch:competitive recap.fr.body[-1].contents append value {"text": "\n", "extra": [{"text": "耪","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "bénit son groupe"}]}
$data modify storage switch:competitive recap.en.body[-1].contents append value {"text": "\n", "extra": [{"text": "耪","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "blesses their own group"}]}

