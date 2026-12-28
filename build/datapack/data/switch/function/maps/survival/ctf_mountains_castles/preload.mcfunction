
#> switch:maps/survival/ctf_mountains_castles/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ctf_mountains_castles/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ctf_mountains_castles",area:"-11882 -5985 -11754 -5857",camera:"-11777 -5962"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11777 -5962

execute if score #preload switch.data matches 0 in switch:game run forceload add -11818 -5921
execute if score #preload switch.data matches 1 in switch:game run forceload add -11850 -5953
execute if score #preload switch.data matches 1 in switch:game run forceload add -11850 -5889
execute if score #preload switch.data matches 1 in switch:game run forceload add -11786 -5953
execute if score #preload switch.data matches 1 in switch:game run forceload add -11786 -5889
execute if score #preload switch.data matches 2 in switch:game run forceload add -11882 -5985
execute if score #preload switch.data matches 2 in switch:game run forceload add -11882 -5921
execute if score #preload switch.data matches 2 in switch:game run forceload add -11882 -5857
execute if score #preload switch.data matches 2 in switch:game run forceload add -11818 -5985
execute if score #preload switch.data matches 2 in switch:game run forceload add -11818 -5857
execute if score #preload switch.data matches 2 in switch:game run forceload add -11754 -5985
execute if score #preload switch.data matches 2 in switch:game run forceload add -11754 -5921
execute if score #preload switch.data matches 2 in switch:game run forceload add -11754 -5857

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/ctf_mountains_castles/preload 3t

