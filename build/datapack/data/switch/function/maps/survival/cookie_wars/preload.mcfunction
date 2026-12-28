
#> switch:maps/survival/cookie_wars/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/cookie_wars/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"cookie_wars",area:"-7896 -1896 -7704 -1704",camera:"-7752 -1771"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7752 -1771

execute if score #preload switch.data matches 0 in switch:game run forceload add -7800 -1800
execute if score #preload switch.data matches 1 in switch:game run forceload add -7832 -1832
execute if score #preload switch.data matches 1 in switch:game run forceload add -7832 -1768
execute if score #preload switch.data matches 1 in switch:game run forceload add -7768 -1832
execute if score #preload switch.data matches 1 in switch:game run forceload add -7768 -1768
execute if score #preload switch.data matches 2 in switch:game run forceload add -7864 -1864
execute if score #preload switch.data matches 2 in switch:game run forceload add -7864 -1800
execute if score #preload switch.data matches 2 in switch:game run forceload add -7864 -1736
execute if score #preload switch.data matches 2 in switch:game run forceload add -7800 -1864
execute if score #preload switch.data matches 2 in switch:game run forceload add -7800 -1736
execute if score #preload switch.data matches 2 in switch:game run forceload add -7736 -1864
execute if score #preload switch.data matches 2 in switch:game run forceload add -7736 -1800
execute if score #preload switch.data matches 2 in switch:game run forceload add -7736 -1736
execute if score #preload switch.data matches 3 in switch:game run forceload add -7896 -1896
execute if score #preload switch.data matches 3 in switch:game run forceload add -7896 -1832
execute if score #preload switch.data matches 3 in switch:game run forceload add -7896 -1768
execute if score #preload switch.data matches 3 in switch:game run forceload add -7896 -1704
execute if score #preload switch.data matches 3 in switch:game run forceload add -7832 -1896
execute if score #preload switch.data matches 3 in switch:game run forceload add -7832 -1704
execute if score #preload switch.data matches 3 in switch:game run forceload add -7768 -1896
execute if score #preload switch.data matches 3 in switch:game run forceload add -7768 -1704
execute if score #preload switch.data matches 3 in switch:game run forceload add -7704 -1896
execute if score #preload switch.data matches 3 in switch:game run forceload add -7704 -1832
execute if score #preload switch.data matches 3 in switch:game run forceload add -7704 -1768
execute if score #preload switch.data matches 3 in switch:game run forceload add -7704 -1704

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/cookie_wars/preload 3t

