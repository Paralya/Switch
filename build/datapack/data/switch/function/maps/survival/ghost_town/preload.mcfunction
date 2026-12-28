
#> switch:maps/survival/ghost_town/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ghost_town/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ghost_town",area:"-5965 6028 -5965 6028",camera:"-5988 6034"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5988 6034

execute if score #preload switch.data matches 0 in switch:game run forceload add -5965 6028

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/ghost_town/preload 3t

