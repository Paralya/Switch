
#> switch:competitive/auction/sale/sold/step_30
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

scoreboard players set #auction_sold_active switch.data 0
function switch:competitive/auction/leave
scoreboard players add #auction_sold_step switch.data 1

