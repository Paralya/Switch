
#> switch:maps/survival/snow_hills/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/snow_hills/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"snow_hills",area:"-7944 -3971 -7816 -3843",camera:"-7934 -3905"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7934 -3905

execute if score #preload switch.data matches 0 in switch:game run forceload add -7880 -3907
execute if score #preload switch.data matches 1 in switch:game run forceload add -7912 -3939
execute if score #preload switch.data matches 1 in switch:game run forceload add -7912 -3875
execute if score #preload switch.data matches 1 in switch:game run forceload add -7848 -3939
execute if score #preload switch.data matches 1 in switch:game run forceload add -7848 -3875
execute if score #preload switch.data matches 2 in switch:game run forceload add -7944 -3971
execute if score #preload switch.data matches 2 in switch:game run forceload add -7944 -3907
execute if score #preload switch.data matches 2 in switch:game run forceload add -7944 -3843
execute if score #preload switch.data matches 2 in switch:game run forceload add -7880 -3971
execute if score #preload switch.data matches 2 in switch:game run forceload add -7880 -3843
execute if score #preload switch.data matches 2 in switch:game run forceload add -7816 -3971
execute if score #preload switch.data matches 2 in switch:game run forceload add -7816 -3907
execute if score #preload switch.data matches 2 in switch:game run forceload add -7816 -3843

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/snow_hills/preload 3t

