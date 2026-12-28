
#> switch:maps/survival/ctf_forest_castles/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ctf_forest_castles/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ctf_forest_castles",area:"-11981 -11924 -11917 -11860",camera:"-11981 -11929"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11981 -11929

execute if score #preload switch.data matches 0 in switch:game run forceload add -11949 -11892
execute if score #preload switch.data matches 1 in switch:game run forceload add -11981 -11924
execute if score #preload switch.data matches 1 in switch:game run forceload add -11981 -11860
execute if score #preload switch.data matches 1 in switch:game run forceload add -11917 -11924
execute if score #preload switch.data matches 1 in switch:game run forceload add -11917 -11860

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/ctf_forest_castles/preload 3t

