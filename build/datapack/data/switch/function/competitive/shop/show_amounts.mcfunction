
#> switch:competitive/shop/show_amounts
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_amount
#			switch:competitive/shop/give_to
#

function switch:competitive/topaz/read
execute store result storage switch:competitive temp.receiver int 1 run scoreboard players get #receiver switch.competitive
function switch:competitive/shop/read_receiver with storage switch:competitive temp
execute store result storage switch:competitive temp.gift.left int 1 run scoreboard players get #gift switch.competitive
data modify storage switch:competitive temp.gift.color_0 set value "dark_gray"
execute if score #gift switch.competitive matches 1.. run data modify storage switch:competitive temp.gift.color_0 set value "white"
data modify storage switch:competitive temp.gift.color_1 set value "dark_gray"
execute if score #gift switch.competitive matches 2.. run data modify storage switch:competitive temp.gift.color_1 set value "white"
data modify storage switch:competitive temp.gift.color_2 set value "dark_gray"
execute if score #gift switch.competitive matches 3.. run data modify storage switch:competitive temp.gift.color_2 set value "white"
data modify storage switch:competitive temp.gift.color_3 set value "dark_gray"
execute if score #gift switch.competitive matches 5.. run data modify storage switch:competitive temp.gift.color_3 set value "white"
data modify storage switch:competitive temp.gift.color_4 set value "dark_gray"
execute if score #gift switch.competitive matches 10.. run data modify storage switch:competitive temp.gift.color_4 set value "white"
data modify storage switch:competitive temp.gift.color_5 set value "dark_gray"
execute if score #gift switch.competitive matches 20.. run data modify storage switch:competitive temp.gift.color_5 set value "white"
scoreboard players operation #trigger switch.competitive = #receiver switch.competitive
scoreboard players operation #trigger switch.competitive *= #10 switch.data
scoreboard players add #trigger switch.competitive 700000
execute store result storage switch:competitive temp.gift.trigger_0 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
execute store result storage switch:competitive temp.gift.trigger_1 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
execute store result storage switch:competitive temp.gift.trigger_2 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
execute store result storage switch:competitive temp.gift.trigger_3 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
execute store result storage switch:competitive temp.gift.trigger_4 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
execute store result storage switch:competitive temp.gift.trigger_5 int 1 run scoreboard players get #trigger switch.competitive
scoreboard players add #trigger switch.competitive 1
function switch:competitive/dialog/amounts/main

