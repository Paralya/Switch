
#> switch:competitive/banners/give
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/config/save_settings [ as @a[tag=!detached] ]
#			switch:competitive/banners/answer
#

scoreboard players set #drawing switch.competitive 1
clear @s *[custom_data~{switch:{banner:true}}]
scoreboard players set #drawing switch.competitive 0
function switch:competitive/banners/draw

