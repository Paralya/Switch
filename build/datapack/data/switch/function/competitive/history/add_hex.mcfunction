
#> switch:competitive/history/add_hex
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/add with storage switch:competitive temp.deed
#
# @args		name (unknown)
#			color (unknown)
#			fr (unknown)
#			target_color (unknown)
#			en (unknown)
#

$data modify storage switch:competitive recap.fr.body[-1].contents append value {"text": "\n", "extra": [{"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "maudit "}, {"text": "$(fr)", "color": "$(target_color)"}]}
$data modify storage switch:competitive recap.en.body[-1].contents append value {"text": "\n", "extra": [{"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " $(name) ", "color": "$(color)"}, {"text": "curses "}, {"text": "$(en)", "color": "$(target_color)"}]}

