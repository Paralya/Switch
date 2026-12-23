
#> switch:competitive/auction/gems/vanish
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/pass
#

scoreboard players set @e[tag=switch.auction.gem] switch.competitive.orb_age 0
execute as @e[tag=switch.auction.gem] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{scale:[0f,0f,0f]}}
tag @e[tag=switch.auction.gem] add switch.auction.gone
tag @e[tag=switch.auction.gone] remove switch.auction.gem

