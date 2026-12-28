
#> switch:maps/survival/vilarles_castillo/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/vilarles_castillo/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"vilarles_castillo",area:"-7975 -7977 -7847 -7849",camera:"-7947 -7834"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7947 -7834

execute if score #preload switch.data matches 0 in switch:game run forceload add -7911 -7913
execute if score #preload switch.data matches 1 in switch:game run forceload add -7943 -7945
execute if score #preload switch.data matches 1 in switch:game run forceload add -7943 -7881
execute if score #preload switch.data matches 1 in switch:game run forceload add -7879 -7945
execute if score #preload switch.data matches 1 in switch:game run forceload add -7879 -7881
execute if score #preload switch.data matches 2 in switch:game run forceload add -7975 -7977
execute if score #preload switch.data matches 2 in switch:game run forceload add -7975 -7913
execute if score #preload switch.data matches 2 in switch:game run forceload add -7975 -7849
execute if score #preload switch.data matches 2 in switch:game run forceload add -7911 -7977
execute if score #preload switch.data matches 2 in switch:game run forceload add -7911 -7849
execute if score #preload switch.data matches 2 in switch:game run forceload add -7847 -7977
execute if score #preload switch.data matches 2 in switch:game run forceload add -7847 -7913
execute if score #preload switch.data matches 2 in switch:game run forceload add -7847 -7849

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/vilarles_castillo/preload 3t

