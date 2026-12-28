
#> switch:maps/survival/memory_mine/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/memory_mine/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"memory_mine",area:"-5985 -11982 -5985 -11982",camera:"-5975 -11967"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5975 -11967

execute if score #preload switch.data matches 0 in switch:game run forceload add -5985 -11982

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/memory_mine/preload 3t

