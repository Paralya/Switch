
#> switch:maps/survival/ctf_flowers/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ctf_flowers/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ctf_flowers",area:"-11931 -7979 -11867 -7915",camera:"-11930 -7974"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11930 -7974

execute if score #preload switch.data matches 0 in switch:game run forceload add -11899 -7947
execute if score #preload switch.data matches 1 in switch:game run forceload add -11931 -7979
execute if score #preload switch.data matches 1 in switch:game run forceload add -11931 -7915
execute if score #preload switch.data matches 1 in switch:game run forceload add -11867 -7979
execute if score #preload switch.data matches 1 in switch:game run forceload add -11867 -7915

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/ctf_flowers/preload 3t

