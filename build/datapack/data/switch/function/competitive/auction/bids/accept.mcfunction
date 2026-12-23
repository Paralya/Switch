
#> switch:competitive/auction/bids/accept
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/offer
#

# The group that led gets its Topaz back
execute if score #bidder switch.competitive matches 1.. run function switch:competitive/auction/bids/pass

scoreboard players operation #bid switch.competitive = #offer switch.competitive
scoreboard players operation #bidder switch.competitive = @s switch.competitive.group
execute store result storage switch:competitive temp.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/auction/bids/take with storage switch:competitive temp
tag @s add switch.auction.leader
function switch:competitive/auction/gems/throw

# The others have some time left to answer, less and less
execute if score #bid_time switch.competitive < #late switch.competitive run scoreboard players operation #bid_time switch.competitive = #late switch.competitive
scoreboard players remove #late switch.competitive 8
execute if score #late switch.competitive matches ..65 run scoreboard players set #late switch.competitive 66

scoreboard players set @a switch.competitive.note 0
function switch:competitive/auction/bids/show
execute as @a[tag=!detached] run function switch:competitive/auction/bids/hud
execute if score #called switch.competitive matches 1 run function switch:competitive/auction/bids/show_effect
execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.7 1.2
execute as @a[tag=!detached] at @s run playsound block.amethyst_block.chime ambient @s ~ ~ ~ 0.9 1.3

