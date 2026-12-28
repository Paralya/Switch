
#> switch:maps/survival/pitch_creep_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/pitch_creep_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"pitch_creep_1",area:"-3980 -3980 -3980 -3980",camera:"-3977 -3987"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3977 -3987

execute if score #preload switch.data matches 0 in switch:game run forceload add -3980 -3980

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/pitch_creep_1/preload 3t

