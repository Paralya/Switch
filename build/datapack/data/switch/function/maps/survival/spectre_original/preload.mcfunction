
#> switch:maps/survival/spectre_original/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/spectre_original/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"spectre_original",area:"-1989 2015 -1925 2079",camera:"-1974 2073"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1974 2073

execute if score #preload switch.data matches 0 in switch:game run forceload add -1957 2047
execute if score #preload switch.data matches 1 in switch:game run forceload add -1989 2015
execute if score #preload switch.data matches 1 in switch:game run forceload add -1989 2079
execute if score #preload switch.data matches 1 in switch:game run forceload add -1925 2015
execute if score #preload switch.data matches 1 in switch:game run forceload add -1925 2079

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/spectre_original/preload 3t

