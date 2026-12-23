
#> switch:competitive/shop/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/open
#			switch:competitive/shop/buy_point
#			switch:competitive/shop/buy_curse
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/buy_boost
#			switch:competitive/shop/buy_halve
#			switch:competitive/shop/choose_receiver
#			switch:competitive/shop/choose_amount
#			switch:competitive/shop/give
#			switch:competitive/objects/main
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/not_open
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/no_group
execute if score @s switch.competitive.at_stall matches 1 run return run function switch:competitive/stalls/answer
function switch:competitive/topaz/read
data modify storage switch:competitive temp.shop set value {point:"#FFB0B0",curse:"#FFB0B0",double:"#FFB0B0",triple:"#FFB0B0",boost:"#FFB0B0",halve:"#FFB0B0",gift:"#FFB0B0"}
execute store result storage switch:competitive temp.shop.topaz int 1 run scoreboard players get #topaz switch.competitive
execute store result storage switch:competitive temp.shop.price int 1 run scoreboard players get #price switch.competitive
function switch:competitive/shop/prices/see
execute if score #topaz switch.competitive >= #price switch.competitive run data modify storage switch:competitive temp.shop.point set value "yellow"
execute if score #topaz switch.competitive >= #price_curse switch.competitive run data modify storage switch:competitive temp.shop.curse set value "yellow"
execute if score #topaz switch.competitive >= #price_double switch.competitive run data modify storage switch:competitive temp.shop.double set value "yellow"
execute if score #topaz switch.competitive >= #price_triple switch.competitive run data modify storage switch:competitive temp.shop.triple set value "yellow"
execute if score #topaz switch.competitive >= #price_boost switch.competitive run data modify storage switch:competitive temp.shop.boost set value "yellow"
execute if score #topaz switch.competitive >= #price_halve switch.competitive run data modify storage switch:competitive temp.shop.halve set value "yellow"
execute if score #gift switch.competitive matches 1.. if score #hidden switch.competitive matches 0 run data modify storage switch:competitive temp.shop.gift set value "white"
function switch:competitive/dialog/shop/main

