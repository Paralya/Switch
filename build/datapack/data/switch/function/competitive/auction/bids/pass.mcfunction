
#> switch:competitive/auction/bids/pass
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/accept
#

function switch:competitive/auction/bids/refund
tag @a remove switch.auction.leader
function switch:competitive/auction/gems/vanish
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.note_block.didgeridoo ambient @s ~ ~ ~ 0.9 1.4

