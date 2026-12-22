
#> switch:competitive/banners/draw
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/banners/refresh [ as @a[tag=!detached] ]
#			switch:competitive/banners/give
#			switch:competitive/banners/propose
#			switch:competitive/request/ask
#			switch:competitive/request/end
#

execute unless score #size switch.competitive matches 2.. run return 0

# Each change of a slot fires inventory_changed at once, which is a click unless #drawing
scoreboard players set #drawing switch.competitive 1
execute if score @s switch.lang matches 0 run function switch:competitive/banners/draw_fr with storage switch:competitive banners.fr
execute if score @s switch.lang matches 1 run function switch:competitive/banners/draw_en with storage switch:competitive banners.en
execute if score @s switch.competitive.group matches 1.. run function switch:competitive/banners/mark_mine
execute if score @s switch.competitive.ask matches 1.. run function switch:competitive/banners/mark_asked
scoreboard players set #drawing switch.competitive 0

