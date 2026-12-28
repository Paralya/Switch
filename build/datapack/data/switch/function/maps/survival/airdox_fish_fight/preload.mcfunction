
#> switch:maps/survival/airdox_fish_fight/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/airdox_fish_fight/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"airdox_fish_fight",area:"12 -11988 140 -11860",camera:"111 -11914"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 111 -11914

execute if score #preload switch.data matches 0 in switch:game run forceload add 76 -11924
execute if score #preload switch.data matches 1 in switch:game run forceload add 44 -11956
execute if score #preload switch.data matches 1 in switch:game run forceload add 44 -11892
execute if score #preload switch.data matches 1 in switch:game run forceload add 108 -11956
execute if score #preload switch.data matches 1 in switch:game run forceload add 108 -11892
execute if score #preload switch.data matches 2 in switch:game run forceload add 12 -11988
execute if score #preload switch.data matches 2 in switch:game run forceload add 12 -11924
execute if score #preload switch.data matches 2 in switch:game run forceload add 12 -11860
execute if score #preload switch.data matches 2 in switch:game run forceload add 76 -11988
execute if score #preload switch.data matches 2 in switch:game run forceload add 76 -11860
execute if score #preload switch.data matches 2 in switch:game run forceload add 140 -11988
execute if score #preload switch.data matches 2 in switch:game run forceload add 140 -11924
execute if score #preload switch.data matches 2 in switch:game run forceload add 140 -11860

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/airdox_fish_fight/preload 3t

