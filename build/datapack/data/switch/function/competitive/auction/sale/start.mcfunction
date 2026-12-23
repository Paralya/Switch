
#> switch:competitive/auction/sale/start
#
# @within	switch:competitive/auction/bids/tick
#

scoreboard players set #auction switch.competitive 3
clear @a[tag=!detached] warped_fungus_on_a_stick
title @a[tag=!detached] actionbar ""
bossbar remove switch:auction/fr
bossbar remove switch:auction/en
tag @e[tag=switch.auction.prize] remove switch.auction.hovering
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #bidder switch.competitive
scoreboard players set #sold switch.competitive 0
function switch:competitive/auction/sale/deliver with storage switch:competitive temp
execute if score #sold switch.competitive matches 0 run return run function switch:competitive/auction/sale/start_unsold
scoreboard players set #auction_sold_step switch.data 0
scoreboard players set #auction_sold_ticks switch.data 0
scoreboard players set #auction_sold_active switch.data 1

