
#> switch:maps/survival/stardust_prison/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_prison/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_prison",area:"-1998 -9975 -1870 -9847",camera:"-1907 -9861"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1907 -9861

execute if score #preload switch.data matches 0 in switch:game run forceload add -1934 -9911
execute if score #preload switch.data matches 1 in switch:game run forceload add -1966 -9943
execute if score #preload switch.data matches 1 in switch:game run forceload add -1966 -9879
execute if score #preload switch.data matches 1 in switch:game run forceload add -1902 -9943
execute if score #preload switch.data matches 1 in switch:game run forceload add -1902 -9879
execute if score #preload switch.data matches 2 in switch:game run forceload add -1998 -9975
execute if score #preload switch.data matches 2 in switch:game run forceload add -1998 -9911
execute if score #preload switch.data matches 2 in switch:game run forceload add -1998 -9847
execute if score #preload switch.data matches 2 in switch:game run forceload add -1934 -9975
execute if score #preload switch.data matches 2 in switch:game run forceload add -1934 -9847
execute if score #preload switch.data matches 2 in switch:game run forceload add -1870 -9975
execute if score #preload switch.data matches 2 in switch:game run forceload add -1870 -9911
execute if score #preload switch.data matches 2 in switch:game run forceload add -1870 -9847

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/stardust_prison/preload 3t

