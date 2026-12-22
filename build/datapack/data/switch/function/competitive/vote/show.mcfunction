
#> switch:competitive/vote/show
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 1 run function switch:engine/voting_time/message

