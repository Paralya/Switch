
#> switch:maps/survival/bowser_castle/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/bowser_castle/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"bowser_castle",area:"-5983 -1973 -5791 -1781",camera:"-5927 -1870"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5927 -1870

execute if score #preload switch.data matches 0 in switch:game run forceload add -5887 -1877
execute if score #preload switch.data matches 1 in switch:game run forceload add -5919 -1909
execute if score #preload switch.data matches 1 in switch:game run forceload add -5919 -1845
execute if score #preload switch.data matches 1 in switch:game run forceload add -5855 -1909
execute if score #preload switch.data matches 1 in switch:game run forceload add -5855 -1845
execute if score #preload switch.data matches 2 in switch:game run forceload add -5951 -1941
execute if score #preload switch.data matches 2 in switch:game run forceload add -5951 -1877
execute if score #preload switch.data matches 2 in switch:game run forceload add -5951 -1813
execute if score #preload switch.data matches 2 in switch:game run forceload add -5887 -1941
execute if score #preload switch.data matches 2 in switch:game run forceload add -5887 -1813
execute if score #preload switch.data matches 2 in switch:game run forceload add -5823 -1941
execute if score #preload switch.data matches 2 in switch:game run forceload add -5823 -1877
execute if score #preload switch.data matches 2 in switch:game run forceload add -5823 -1813
execute if score #preload switch.data matches 3 in switch:game run forceload add -5983 -1973
execute if score #preload switch.data matches 3 in switch:game run forceload add -5983 -1909
execute if score #preload switch.data matches 3 in switch:game run forceload add -5983 -1845
execute if score #preload switch.data matches 3 in switch:game run forceload add -5983 -1781
execute if score #preload switch.data matches 3 in switch:game run forceload add -5919 -1973
execute if score #preload switch.data matches 3 in switch:game run forceload add -5919 -1781
execute if score #preload switch.data matches 3 in switch:game run forceload add -5855 -1973
execute if score #preload switch.data matches 3 in switch:game run forceload add -5855 -1781
execute if score #preload switch.data matches 3 in switch:game run forceload add -5791 -1973
execute if score #preload switch.data matches 3 in switch:game run forceload add -5791 -1909
execute if score #preload switch.data matches 3 in switch:game run forceload add -5791 -1845
execute if score #preload switch.data matches 3 in switch:game run forceload add -5791 -1781

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/bowser_castle/preload 3t

