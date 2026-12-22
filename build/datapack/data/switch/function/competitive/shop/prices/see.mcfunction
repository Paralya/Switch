
#> switch:competitive/shop/prices/see
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#			switch:competitive/shop/choose_boosted
#			switch:competitive/shop/choose_halved
#			switch:competitive/shop/choose_victim
#

scoreboard players operation @s switch.competitive.seen_curse = #price_curse switch.competitive
execute store result storage switch:competitive temp.shop.price_curse int 1 run scoreboard players get #price_curse switch.competitive
scoreboard players operation @s switch.competitive.seen_double = #price_double switch.competitive
execute store result storage switch:competitive temp.shop.price_double int 1 run scoreboard players get #price_double switch.competitive
scoreboard players operation @s switch.competitive.seen_triple = #price_triple switch.competitive
execute store result storage switch:competitive temp.shop.price_triple int 1 run scoreboard players get #price_triple switch.competitive
scoreboard players operation @s switch.competitive.seen_boost = #price_boost switch.competitive
execute store result storage switch:competitive temp.shop.price_boost int 1 run scoreboard players get #price_boost switch.competitive
scoreboard players operation @s switch.competitive.seen_halve = #price_halve switch.competitive
execute store result storage switch:competitive temp.shop.price_halve int 1 run scoreboard players get #price_halve switch.competitive

