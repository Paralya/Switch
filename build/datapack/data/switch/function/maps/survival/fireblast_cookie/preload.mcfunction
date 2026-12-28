
#> switch:maps/survival/fireblast_cookie/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/fireblast_cookie/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"fireblast_cookie",area:"12005 -7994 12069 -7930",camera:"12022 -7965"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 12022 -7965

execute if score #preload switch.data matches 0 in switch:game run forceload add 12037 -7962
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -7994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -7930
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -7994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -7930

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/fireblast_cookie/preload 3t

