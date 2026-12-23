
#> switch:competitive/auction/opening/main
#
# @within	switch:competitive/auction/tick
#

execute if score #camera switch.competitive matches 1 as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag=switch.auction.camera_1,limit=1] @s
execute if score #camera switch.competitive matches 2 as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag=switch.auction.camera_2,limit=1] @s
execute in switch:game run function switch:competitive/auction/opening/tick

