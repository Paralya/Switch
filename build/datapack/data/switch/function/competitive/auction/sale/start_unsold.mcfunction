
#> switch:competitive/auction/sale/start_unsold
#
# @within	switch:competitive/auction/sale/start
#

kill @e[tag=switch.auction.sign]
execute as @a[tag=!detached] run function switch:competitive/auction/sale/say_unsold
scoreboard players set #auction_unsold_step switch.data 0
scoreboard players set #auction_unsold_ticks switch.data 0
scoreboard players set #auction_unsold_active switch.data 1

