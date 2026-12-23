
#> switch:competitive/auction/opening/step_149
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

scoreboard players set #auction_opening_active switch.data 0
function switch:competitive/auction/bids/open
scoreboard players add #auction_opening_step switch.data 1

