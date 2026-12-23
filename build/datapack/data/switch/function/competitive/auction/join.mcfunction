
#> switch:competitive/auction/join
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/arrive
#

execute if score #auction switch.competitive matches 1 run return run function switch:competitive/auction/opening/seat
function switch:competitive/auction/circle/join
execute if score #auction switch.competitive matches 2 run function switch:competitive/auction/bids/give

