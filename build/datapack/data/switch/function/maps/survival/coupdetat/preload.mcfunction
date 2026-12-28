
#> switch:maps/survival/coupdetat/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/coupdetat/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"coupdetat",area:"-3988 2011 -3988 2011",camera:"-3991 2015"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3991 2015

execute if score #preload switch.data matches 0 in switch:game run forceload add -3988 2011

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/coupdetat/preload 3t

