
#> switch:competitive/stalls/tick
#
# @within	switch:competitive/tick
#

execute if score #engine_state switch.data matches 3 run return 0
scoreboard players remove @a[scores={switch.competitive.hold=1..}] switch.competitive.hold 1
scoreboard players remove @a[scores={switch.competitive.note=1..}] switch.competitive.note 1

scoreboard players add #turn switch.competitive 1
scoreboard players operation #shop_beat switch.competitive = #turn switch.competitive
scoreboard players operation #shop_beat switch.competitive %= #2 switch.data
execute if score #shop_beat switch.competitive matches 0 as @e[tag=switch.competitive.stall.turning] at @s run tp @s ~ ~ ~ ~3.6 ~
execute if score #shop_beat switch.competitive matches 0 run function switch:competitive/stalls/lift/main
function switch:competitive/stalls/papers/main

scoreboard players operation #shop_beat switch.competitive = #turn switch.competitive
scoreboard players operation #shop_beat switch.competitive %= #10 switch.data
execute unless score #shop_beat switch.competitive matches 0 run return 0
execute if score #crowd_changed switch.competitive matches 1 in switch:game run function switch:competitive/stalls/crowd
execute in switch:game as @a[tag=!detached,tag=!switch.competitive.in_shop,x=14,y=95,z=-2012,dx=42,dy=20,dz=25] run function switch:competitive/stalls/enter
execute as @a[tag=switch.competitive.in_shop] at @s unless entity @s[tag=!detached,x=14,y=95,z=-2012,dx=42,dy=20,dz=25] run function switch:competitive/stalls/leave
execute as @a[tag=!detached,scores={switch.competitive.looked_at=1..}] unless score @s switch.competitive.note matches 1.. run function switch:competitive/stalls/line/main

