
#> switch:competitive/auction/clear
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#			switch:competitive/finish
#			switch:competitive/close
#			switch:competitive/auction/leave
#

execute if score #auction switch.competitive matches 2 if score #bidder switch.competitive matches 1.. run function switch:competitive/auction/bids/refund
scoreboard players set #auction switch.competitive 0
scoreboard players set #auction_opening_active switch.data 0
scoreboard players set #auction_sold_active switch.data 0
scoreboard players set #auction_unsold_active switch.data 0
kill @e[tag=switch.auction]
bossbar remove switch:auction/fr
bossbar remove switch:auction/en
tag @a remove switch.auction.leader

