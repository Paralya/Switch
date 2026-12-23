
#> switch:competitive/topaz/read
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/message
#			switch:competitive/points/report
#			switch:competitive/topaz/pay
#			switch:competitive/shop/main
#			switch:competitive/shop/buy_point
#			switch:competitive/shop/choose_receiver
#			switch:competitive/shop/show_amounts
#			switch:competitive/shop/give_to
#			switch:competitive/stalls/enter
#			switch:competitive/stalls/line/main
#			switch:competitive/auction/bids/offer
#			switch:competitive/auction/bids/hud
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #group switch.competitive
function switch:competitive/topaz/read_group with storage switch:competitive temp
function switch:competitive/topaz/price

