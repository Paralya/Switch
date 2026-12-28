
#> switch:maps/survival/jn_sakura_pvpbox/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_sakura_pvpbox/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_sakura_pvpbox",area:"-5982 10018 -5918 10082",camera:"-5922 10084"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5922 10084

execute if score #preload switch.data matches 0 in switch:game run forceload add -5950 10050
execute if score #preload switch.data matches 1 in switch:game run forceload add -5982 10018
execute if score #preload switch.data matches 1 in switch:game run forceload add -5982 10082
execute if score #preload switch.data matches 1 in switch:game run forceload add -5918 10018
execute if score #preload switch.data matches 1 in switch:game run forceload add -5918 10082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jn_sakura_pvpbox/preload 3t

