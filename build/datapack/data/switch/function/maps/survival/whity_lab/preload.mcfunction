
#> switch:maps/survival/whity_lab/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/whity_lab/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"whity_lab",area:"-7981 2019 -7917 2083",camera:"-7919 2003"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7919 2003

execute if score #preload switch.data matches 0 in switch:game run forceload add -7949 2051
execute if score #preload switch.data matches 1 in switch:game run forceload add -7981 2019
execute if score #preload switch.data matches 1 in switch:game run forceload add -7981 2083
execute if score #preload switch.data matches 1 in switch:game run forceload add -7917 2019
execute if score #preload switch.data matches 1 in switch:game run forceload add -7917 2083

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/whity_lab/preload 3t

