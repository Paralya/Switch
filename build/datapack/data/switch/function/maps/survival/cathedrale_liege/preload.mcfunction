
#> switch:maps/survival/cathedrale_liege/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/cathedrale_liege/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"cathedrale_liege",area:"-1963 -5990 -1899 -5926",camera:"-1967 -5948"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1967 -5948

execute if score #preload switch.data matches 0 in switch:game run forceload add -1931 -5958
execute if score #preload switch.data matches 1 in switch:game run forceload add -1963 -5990
execute if score #preload switch.data matches 1 in switch:game run forceload add -1963 -5926
execute if score #preload switch.data matches 1 in switch:game run forceload add -1899 -5990
execute if score #preload switch.data matches 1 in switch:game run forceload add -1899 -5926

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/cathedrale_liege/preload 3t

