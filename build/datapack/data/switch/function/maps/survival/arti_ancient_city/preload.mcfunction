
#> switch:maps/survival/arti_ancient_city/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/arti_ancient_city/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"arti_ancient_city",area:"2023 -11973 2087 -11909",camera:"2078 -11896"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2078 -11896

execute if score #preload switch.data matches 0 in switch:game run forceload add 2055 -11941
execute if score #preload switch.data matches 1 in switch:game run forceload add 2023 -11973
execute if score #preload switch.data matches 1 in switch:game run forceload add 2023 -11909
execute if score #preload switch.data matches 1 in switch:game run forceload add 2087 -11973
execute if score #preload switch.data matches 1 in switch:game run forceload add 2087 -11909

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/arti_ancient_city/preload 3t

