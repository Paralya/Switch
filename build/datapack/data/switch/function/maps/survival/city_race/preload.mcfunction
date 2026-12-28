
#> switch:maps/survival/city_race/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/city_race/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"city_race",area:"6406 -5871 6598 -5679",camera:"6411 -5806"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6411 -5806

execute if score #preload switch.data matches 0 in switch:game run forceload add 6502 -5775
execute if score #preload switch.data matches 1 in switch:game run forceload add 6470 -5807
execute if score #preload switch.data matches 1 in switch:game run forceload add 6470 -5743
execute if score #preload switch.data matches 1 in switch:game run forceload add 6534 -5807
execute if score #preload switch.data matches 1 in switch:game run forceload add 6534 -5743
execute if score #preload switch.data matches 2 in switch:game run forceload add 6438 -5839
execute if score #preload switch.data matches 2 in switch:game run forceload add 6438 -5775
execute if score #preload switch.data matches 2 in switch:game run forceload add 6438 -5711
execute if score #preload switch.data matches 2 in switch:game run forceload add 6502 -5839
execute if score #preload switch.data matches 2 in switch:game run forceload add 6502 -5711
execute if score #preload switch.data matches 2 in switch:game run forceload add 6566 -5839
execute if score #preload switch.data matches 2 in switch:game run forceload add 6566 -5775
execute if score #preload switch.data matches 2 in switch:game run forceload add 6566 -5711
execute if score #preload switch.data matches 3 in switch:game run forceload add 6406 -5871
execute if score #preload switch.data matches 3 in switch:game run forceload add 6406 -5807
execute if score #preload switch.data matches 3 in switch:game run forceload add 6406 -5743
execute if score #preload switch.data matches 3 in switch:game run forceload add 6406 -5679
execute if score #preload switch.data matches 3 in switch:game run forceload add 6470 -5871
execute if score #preload switch.data matches 3 in switch:game run forceload add 6470 -5679
execute if score #preload switch.data matches 3 in switch:game run forceload add 6534 -5871
execute if score #preload switch.data matches 3 in switch:game run forceload add 6534 -5679
execute if score #preload switch.data matches 3 in switch:game run forceload add 6598 -5871
execute if score #preload switch.data matches 3 in switch:game run forceload add 6598 -5807
execute if score #preload switch.data matches 3 in switch:game run forceload add 6598 -5743
execute if score #preload switch.data matches 3 in switch:game run forceload add 6598 -5679

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/city_race/preload 3t

