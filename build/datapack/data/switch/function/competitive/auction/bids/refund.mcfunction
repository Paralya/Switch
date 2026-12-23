
#> switch:competitive/auction/bids/refund
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/clear
#			switch:competitive/auction/bids/pass
#

scoreboard players operation #group switch.competitive = #bidder switch.competitive
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #bidder switch.competitive
function switch:competitive/auction/bids/refund_group with storage switch:competitive temp

