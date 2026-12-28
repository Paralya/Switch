
#> switch:maps/survival/ctf_nether/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ctf_nether/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ctf_nether",area:"-11995 -9921 -11803 -9729",camera:"-11944 -9796"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11944 -9796

execute if score #preload switch.data matches 0 in switch:game run forceload add -11899 -9825
execute if score #preload switch.data matches 1 in switch:game run forceload add -11931 -9857
execute if score #preload switch.data matches 1 in switch:game run forceload add -11931 -9793
execute if score #preload switch.data matches 1 in switch:game run forceload add -11867 -9857
execute if score #preload switch.data matches 1 in switch:game run forceload add -11867 -9793
execute if score #preload switch.data matches 2 in switch:game run forceload add -11963 -9889
execute if score #preload switch.data matches 2 in switch:game run forceload add -11963 -9825
execute if score #preload switch.data matches 2 in switch:game run forceload add -11963 -9761
execute if score #preload switch.data matches 2 in switch:game run forceload add -11899 -9889
execute if score #preload switch.data matches 2 in switch:game run forceload add -11899 -9761
execute if score #preload switch.data matches 2 in switch:game run forceload add -11835 -9889
execute if score #preload switch.data matches 2 in switch:game run forceload add -11835 -9825
execute if score #preload switch.data matches 2 in switch:game run forceload add -11835 -9761
execute if score #preload switch.data matches 3 in switch:game run forceload add -11995 -9921
execute if score #preload switch.data matches 3 in switch:game run forceload add -11995 -9857
execute if score #preload switch.data matches 3 in switch:game run forceload add -11995 -9793
execute if score #preload switch.data matches 3 in switch:game run forceload add -11995 -9729
execute if score #preload switch.data matches 3 in switch:game run forceload add -11931 -9921
execute if score #preload switch.data matches 3 in switch:game run forceload add -11931 -9729
execute if score #preload switch.data matches 3 in switch:game run forceload add -11867 -9921
execute if score #preload switch.data matches 3 in switch:game run forceload add -11867 -9729
execute if score #preload switch.data matches 3 in switch:game run forceload add -11803 -9921
execute if score #preload switch.data matches 3 in switch:game run forceload add -11803 -9857
execute if score #preload switch.data matches 3 in switch:game run forceload add -11803 -9793
execute if score #preload switch.data matches 3 in switch:game run forceload add -11803 -9729

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/ctf_nether/preload 3t

