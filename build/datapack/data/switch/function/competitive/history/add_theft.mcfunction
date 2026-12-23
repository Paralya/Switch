
#> switch:competitive/history/add_theft
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		name (unknown)
#			color (unknown)
#			amount (unknown)
#			unit (unknown)
#			fr (unknown)
#			target_color (unknown)
#			en (unknown)
#

$data modify storage switch:competitive recap.fr.body[-1].contents append value {"text": "\n", "extra": [{"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "vole $(amount) $(unit) à "}, {"text": "$(fr)", "color": "$(target_color)"}]}
$data modify storage switch:competitive recap.en.body[-1].contents append value {"text": "\n", "extra": [{"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "steals $(amount) $(unit) from "}, {"text": "$(en)", "color": "$(target_color)"}]}

