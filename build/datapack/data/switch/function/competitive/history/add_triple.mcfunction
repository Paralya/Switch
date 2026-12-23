
#> switch:competitive/history/add_triple
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		name (unknown)
#			color (unknown)
#

$data modify storage switch:competitive recap.fr.body[-1].contents append value {"text": "\n", "extra": [{"text": "耩","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "triple son vote"}]}
$data modify storage switch:competitive recap.en.body[-1].contents append value {"text": "\n", "extra": [{"text": "耩","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "triples their own vote"}]}

