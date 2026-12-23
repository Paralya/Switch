
#> switch:competitive/request/already_refused
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/request/ask
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Ce groupe a déjà refusé votre demande"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["This group already refused your request"]}]}
function switch:competitive/banners/deny

