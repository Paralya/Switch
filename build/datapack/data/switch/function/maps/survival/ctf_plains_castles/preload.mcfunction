
#> switch:maps/survival/ctf_plains_castles/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ctf_plains_castles/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ctf_plains_castles",area:"-11925 -3982 -11733 -3790",camera:"-11889 -3830"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11889 -3830

execute if score #preload switch.data matches 0 in switch:game run forceload add -11829 -3886
execute if score #preload switch.data matches 1 in switch:game run forceload add -11861 -3918
execute if score #preload switch.data matches 1 in switch:game run forceload add -11861 -3854
execute if score #preload switch.data matches 1 in switch:game run forceload add -11797 -3918
execute if score #preload switch.data matches 1 in switch:game run forceload add -11797 -3854
execute if score #preload switch.data matches 2 in switch:game run forceload add -11893 -3950
execute if score #preload switch.data matches 2 in switch:game run forceload add -11893 -3886
execute if score #preload switch.data matches 2 in switch:game run forceload add -11893 -3822
execute if score #preload switch.data matches 2 in switch:game run forceload add -11829 -3950
execute if score #preload switch.data matches 2 in switch:game run forceload add -11829 -3822
execute if score #preload switch.data matches 2 in switch:game run forceload add -11765 -3950
execute if score #preload switch.data matches 2 in switch:game run forceload add -11765 -3886
execute if score #preload switch.data matches 2 in switch:game run forceload add -11765 -3822
execute if score #preload switch.data matches 3 in switch:game run forceload add -11925 -3982
execute if score #preload switch.data matches 3 in switch:game run forceload add -11925 -3918
execute if score #preload switch.data matches 3 in switch:game run forceload add -11925 -3854
execute if score #preload switch.data matches 3 in switch:game run forceload add -11925 -3790
execute if score #preload switch.data matches 3 in switch:game run forceload add -11861 -3982
execute if score #preload switch.data matches 3 in switch:game run forceload add -11861 -3790
execute if score #preload switch.data matches 3 in switch:game run forceload add -11797 -3982
execute if score #preload switch.data matches 3 in switch:game run forceload add -11797 -3790
execute if score #preload switch.data matches 3 in switch:game run forceload add -11733 -3982
execute if score #preload switch.data matches 3 in switch:game run forceload add -11733 -3918
execute if score #preload switch.data matches 3 in switch:game run forceload add -11733 -3854
execute if score #preload switch.data matches 3 in switch:game run forceload add -11733 -3790

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/ctf_plains_castles/preload 3t

