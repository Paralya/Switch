
#> switch:maps/survival/glassrunner/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/glassrunner/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"glassrunner",area:"-3846 -1846 -3654 -1654",camera:"-3747 -1763"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3747 -1763

execute if score #preload switch.data matches 0 in switch:game run forceload add -3750 -1750
execute if score #preload switch.data matches 1 in switch:game run forceload add -3782 -1782
execute if score #preload switch.data matches 1 in switch:game run forceload add -3782 -1718
execute if score #preload switch.data matches 1 in switch:game run forceload add -3718 -1782
execute if score #preload switch.data matches 1 in switch:game run forceload add -3718 -1718
execute if score #preload switch.data matches 2 in switch:game run forceload add -3814 -1814
execute if score #preload switch.data matches 2 in switch:game run forceload add -3814 -1750
execute if score #preload switch.data matches 2 in switch:game run forceload add -3814 -1686
execute if score #preload switch.data matches 2 in switch:game run forceload add -3750 -1814
execute if score #preload switch.data matches 2 in switch:game run forceload add -3750 -1686
execute if score #preload switch.data matches 2 in switch:game run forceload add -3686 -1814
execute if score #preload switch.data matches 2 in switch:game run forceload add -3686 -1750
execute if score #preload switch.data matches 2 in switch:game run forceload add -3686 -1686
execute if score #preload switch.data matches 3 in switch:game run forceload add -3846 -1846
execute if score #preload switch.data matches 3 in switch:game run forceload add -3846 -1782
execute if score #preload switch.data matches 3 in switch:game run forceload add -3846 -1718
execute if score #preload switch.data matches 3 in switch:game run forceload add -3846 -1654
execute if score #preload switch.data matches 3 in switch:game run forceload add -3782 -1846
execute if score #preload switch.data matches 3 in switch:game run forceload add -3782 -1654
execute if score #preload switch.data matches 3 in switch:game run forceload add -3718 -1846
execute if score #preload switch.data matches 3 in switch:game run forceload add -3718 -1654
execute if score #preload switch.data matches 3 in switch:game run forceload add -3654 -1846
execute if score #preload switch.data matches 3 in switch:game run forceload add -3654 -1782
execute if score #preload switch.data matches 3 in switch:game run forceload add -3654 -1718
execute if score #preload switch.data matches 3 in switch:game run forceload add -3654 -1654

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/glassrunner/preload 3t

