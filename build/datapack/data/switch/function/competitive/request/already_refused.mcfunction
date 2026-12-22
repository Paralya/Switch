
#> switch:competitive/request/already_refused
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/request/ask
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Ce groupe a déjà refusé votre demande", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "This group already refused your request", "color": "#FF3347"}
function switch:competitive/banners/deny

