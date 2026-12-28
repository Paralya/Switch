
#> switch:maps/survival/ancienne_egypte_2013/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ancienne_egypte_2013/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ancienne_egypte_2013",area:"6015 10024 6079 10088",camera:"6022 10029"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6022 10029

execute if score #preload switch.data matches 0 in switch:game run forceload add 6047 10056
execute if score #preload switch.data matches 1 in switch:game run forceload add 6015 10024
execute if score #preload switch.data matches 1 in switch:game run forceload add 6015 10088
execute if score #preload switch.data matches 1 in switch:game run forceload add 6079 10024
execute if score #preload switch.data matches 1 in switch:game run forceload add 6079 10088

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/ancienne_egypte_2013/preload 3t

