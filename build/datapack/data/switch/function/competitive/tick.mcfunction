
#> switch:competitive/tick
#
# @within	switch:tick
#

execute if score #finale_active switch.data matches 1 run function switch:competitive/ceremony/main
execute in switch:game as @a[tag=!detached,gamemode=adventure,x=-300,y=-64,z=-2300,dx=600,dy=158,dz=600] run function switch:competitive/to_arrival
execute if score #state switch.competitive matches 1 run function switch:competitive/banners/tick
execute if score #state switch.competitive matches 1 as @a[tag=!detached,scores={switch.competitive.ask_ticks=1..}] run function switch:competitive/request/wait
execute if score #state switch.competitive matches 2 if score #engine_state switch.data matches 2 run function switch:competitive/vote/tick
execute if score #auction switch.competitive matches 1.. run function switch:competitive/auction/tick
execute if score #coup_active switch.data matches 1 run function switch:competitive/objects/coup/tick
execute if score #state switch.competitive matches 1.. run function switch:competitive/stalls/tick

