
#> switch:competitive/shop/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/shop/choose_boosted
#			switch:competitive/shop/choose_halved
#			switch:competitive/shop/choose_victim
#			switch:competitive/shop/choose_receiver
#			switch:competitive/shop/buy_point
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost
#			switch:competitive/shop/boost_slot
#			switch:competitive/shop/halve
#			switch:competitive/shop/halve_slot
#			switch:competitive/shop/curse
#			switch:competitive/shop/choose_amount
#			switch:competitive/shop/give
#			switch:competitive/stalls/build {run:"function switch:competitive/shop/main",executor:"source"} [ as @e[type=interaction,tag=switch.competitive.stall.new] ]
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/not_open
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/no_group
function switch:competitive/topaz/read
function switch:competitive/shop/is_voting
data modify storage switch:competitive temp.shop set value {point:"dark_gray",curse:"dark_gray",double:"dark_gray",triple:"dark_gray",boost:"dark_gray",halve:"dark_gray",gift:"dark_gray"}
execute store result storage switch:competitive temp.shop.topaz int 1 run scoreboard players get #topaz switch.competitive
execute store result storage switch:competitive temp.shop.price int 1 run scoreboard players get #price switch.competitive
function switch:competitive/shop/prices/see
execute if score #topaz switch.competitive >= #price switch.competitive run data modify storage switch:competitive temp.shop.point set value "white"
execute if score #voting switch.competitive matches 1 if score #topaz switch.competitive >= #price_curse switch.competitive run data modify storage switch:competitive temp.shop.curse set value "white"
execute if score #voting switch.competitive matches 1 if score #topaz switch.competitive >= #price_double switch.competitive run data modify storage switch:competitive temp.shop.double set value "white"
execute if score #voting switch.competitive matches 1 if score #topaz switch.competitive >= #price_triple switch.competitive run data modify storage switch:competitive temp.shop.triple set value "white"
execute if score #voting switch.competitive matches 1 if score #topaz switch.competitive >= #price_boost switch.competitive run data modify storage switch:competitive temp.shop.boost set value "white"
execute if score #voting switch.competitive matches 1 if score #topaz switch.competitive >= #price_halve switch.competitive run data modify storage switch:competitive temp.shop.halve set value "white"
execute if score #gift switch.competitive matches 1.. if score #hidden switch.competitive matches 0 run data modify storage switch:competitive temp.shop.gift set value "white"
function switch:competitive/dialog/shop/main

