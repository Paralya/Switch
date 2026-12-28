
#> switch:maps/survival/sudoku_craft/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sudoku_craft/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sudoku_craft",area:"-1971 -7963 -1907 -7899",camera:"-1983 -7973"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1983 -7973

execute if score #preload switch.data matches 0 in switch:game run forceload add -1939 -7931
execute if score #preload switch.data matches 1 in switch:game run forceload add -1971 -7963
execute if score #preload switch.data matches 1 in switch:game run forceload add -1971 -7899
execute if score #preload switch.data matches 1 in switch:game run forceload add -1907 -7963
execute if score #preload switch.data matches 1 in switch:game run forceload add -1907 -7899

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sudoku_craft/preload 3t

