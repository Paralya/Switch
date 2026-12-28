
#> switch:maps/survival/jn_murder_mystery/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_murder_mystery/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_murder_mystery",area:"-3957 10029 -3893 10093",camera:"-3880 10089"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3880 10089

execute if score #preload switch.data matches 0 in switch:game run forceload add -3925 10061
execute if score #preload switch.data matches 1 in switch:game run forceload add -3957 10029
execute if score #preload switch.data matches 1 in switch:game run forceload add -3957 10093
execute if score #preload switch.data matches 1 in switch:game run forceload add -3893 10029
execute if score #preload switch.data matches 1 in switch:game run forceload add -3893 10093

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jn_murder_mystery/preload 3t

