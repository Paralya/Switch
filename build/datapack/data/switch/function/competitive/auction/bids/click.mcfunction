
#> switch:competitive/auction/bids/click
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/tick [ as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s ]
#

execute if score @s switch.competitive.hold matches 1.. run return run scoreboard players set @s switch.competitive.hold 6
scoreboard players set @s switch.competitive.hold 6
scoreboard players set #raise switch.competitive 0
execute if items entity @s weapon.mainhand warped_fungus_on_a_stick[count=1] run scoreboard players set #raise switch.competitive 1
execute if items entity @s weapon.mainhand warped_fungus_on_a_stick[count=5] run scoreboard players set #raise switch.competitive 5
execute if items entity @s weapon.mainhand warped_fungus_on_a_stick[count=10] run scoreboard players set #raise switch.competitive 10
execute if score #raise switch.competitive matches 1.. if score @s switch.competitive.group matches 1.. run function switch:competitive/auction/bids/offer

