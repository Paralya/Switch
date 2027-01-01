
#> switch:maps/survival/sos_ouistiti/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sos_ouistiti/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sos_ouistiti",area:"12021 -3978 12021 -3978",camera:"12034 -3987"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 12034 -3987

execute if score #preload switch.data matches 0 in switch:game run forceload add 12021 -3978

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/sos_ouistiti/preload 3t

