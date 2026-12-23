
#> switch:competitive/auction/bids/tick
#
# @within	switch:competitive/auction/tick
#

execute as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] at @s run function switch:competitive/auction/bids/click
execute if score #pulse switch.competitive matches 1.. run function switch:competitive/auction/bids/calm

scoreboard players remove #bid_time switch.competitive 1
execute store result bossbar switch:auction/fr value run scoreboard players get #bid_time switch.competitive
execute store result bossbar switch:auction/en value run scoreboard players get #bid_time switch.competitive
execute if score #bid_time switch.competitive matches 60 run function switch:competitive/auction/sale/call_0
execute if score #bid_time switch.competitive matches 40 run function switch:competitive/auction/sale/call_1
execute if score #bid_time switch.competitive matches 20 run function switch:competitive/auction/sale/call_2
execute if score #bid_time switch.competitive matches ..0 run return run function switch:competitive/auction/sale/start

scoreboard players operation #bar switch.competitive = #bid_time switch.competitive
scoreboard players operation #bar switch.competitive %= #10 switch.data
execute if score #bar switch.competitive matches 0 as @a[tag=!detached] unless score @s switch.competitive.note matches 1.. run function switch:competitive/auction/bids/hud

# A stack thrown away or put aside comes back
execute if score #bar switch.competitive matches 0 in switch:game run kill @e[type=item,x=-80,y=60,z=-2040,dx=100,dy=100,dz=80]
execute if score #bar switch.competitive matches 5 as @a[tag=!detached,scores={switch.competitive.group=1..}] if items entity @s hotbar.* warped_fungus_on_a_stick[count=1] if items entity @s hotbar.* warped_fungus_on_a_stick[count=5] if items entity @s hotbar.* warped_fungus_on_a_stick[count=10] run tag @s add switch.auction.ready
execute if score #bar switch.competitive matches 5 as @a[tag=!detached,tag=!switch.auction.ready] run function switch:competitive/auction/bids/give
tag @a remove switch.auction.ready

