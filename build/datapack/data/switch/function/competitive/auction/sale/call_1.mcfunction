
#> switch:competitive/auction/sale/call_1
#
# @within	switch:competitive/auction/bids/tick
#

execute if score #bidder switch.competitive matches 0 run return 0
scoreboard players set #called switch.competitive 1
execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[tag=switch.auction.effect,limit=1] text set value {"text": "Deux fois...", "color": "#FFA600", "bold": true}
execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[tag=switch.auction.effect,limit=1] text set value {"text": "Going twice...", "color": "#FFA600", "bold": true}
data merge entity @e[tag=switch.auction.effect,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0f,0f],scale:[1.6f,1.6f,1.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @a[tag=!detached] run function switch:competitive/auction/sale/say_1
execute as @a[tag=!detached] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.85
execute as @a[tag=!detached] at @s run playsound block.wood.place ambient @s ~ ~ ~ 1 0.7

