
#> switch:maps/survival/old_japan_apocalypse/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/old_japan_apocalypse/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"old_japan_apocalypse",area:"4019 10019 4083 10083",camera:"4066 10020"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4066 10020

execute if score #preload switch.data matches 0 in switch:game run forceload add 4051 10051
execute if score #preload switch.data matches 1 in switch:game run forceload add 4019 10019
execute if score #preload switch.data matches 1 in switch:game run forceload add 4019 10083
execute if score #preload switch.data matches 1 in switch:game run forceload add 4083 10019
execute if score #preload switch.data matches 1 in switch:game run forceload add 4083 10083

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/old_japan_apocalypse/preload 3t

