
#> switch:maps/survival/trackmania_stadium_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/trackmania_stadium_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"trackmania_stadium_1",area:"-3849 -5922 -3657 -5730",camera:"-3651 -5901"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3651 -5901

execute if score #preload switch.data matches 0 in switch:game run forceload add -3753 -5826
execute if score #preload switch.data matches 1 in switch:game run forceload add -3785 -5858
execute if score #preload switch.data matches 1 in switch:game run forceload add -3785 -5794
execute if score #preload switch.data matches 1 in switch:game run forceload add -3721 -5858
execute if score #preload switch.data matches 1 in switch:game run forceload add -3721 -5794
execute if score #preload switch.data matches 2 in switch:game run forceload add -3817 -5890
execute if score #preload switch.data matches 2 in switch:game run forceload add -3817 -5826
execute if score #preload switch.data matches 2 in switch:game run forceload add -3817 -5762
execute if score #preload switch.data matches 2 in switch:game run forceload add -3753 -5890
execute if score #preload switch.data matches 2 in switch:game run forceload add -3753 -5762
execute if score #preload switch.data matches 2 in switch:game run forceload add -3689 -5890
execute if score #preload switch.data matches 2 in switch:game run forceload add -3689 -5826
execute if score #preload switch.data matches 2 in switch:game run forceload add -3689 -5762
execute if score #preload switch.data matches 3 in switch:game run forceload add -3849 -5922
execute if score #preload switch.data matches 3 in switch:game run forceload add -3849 -5858
execute if score #preload switch.data matches 3 in switch:game run forceload add -3849 -5794
execute if score #preload switch.data matches 3 in switch:game run forceload add -3849 -5730
execute if score #preload switch.data matches 3 in switch:game run forceload add -3785 -5922
execute if score #preload switch.data matches 3 in switch:game run forceload add -3785 -5730
execute if score #preload switch.data matches 3 in switch:game run forceload add -3721 -5922
execute if score #preload switch.data matches 3 in switch:game run forceload add -3721 -5730
execute if score #preload switch.data matches 3 in switch:game run forceload add -3657 -5922
execute if score #preload switch.data matches 3 in switch:game run forceload add -3657 -5858
execute if score #preload switch.data matches 3 in switch:game run forceload add -3657 -5794
execute if score #preload switch.data matches 3 in switch:game run forceload add -3657 -5730

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/trackmania_stadium_1/preload 3t

