
#> switch:competitive/auction/sale/unsold/step_24
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

scoreboard players set #auction_unsold_active switch.data 0
function switch:competitive/auction/leave
scoreboard players add #auction_unsold_step switch.data 1

