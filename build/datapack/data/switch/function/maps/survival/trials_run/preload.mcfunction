
#> switch:maps/survival/trials_run/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/trials_run/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"trials_run",area:"4054 8054 4246 8246",camera:"4079 8203"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4079 8203

execute if score #preload switch.data matches 0 in switch:game run forceload add 4150 8150
execute if score #preload switch.data matches 1 in switch:game run forceload add 4118 8118
execute if score #preload switch.data matches 1 in switch:game run forceload add 4118 8182
execute if score #preload switch.data matches 1 in switch:game run forceload add 4182 8118
execute if score #preload switch.data matches 1 in switch:game run forceload add 4182 8182
execute if score #preload switch.data matches 2 in switch:game run forceload add 4086 8086
execute if score #preload switch.data matches 2 in switch:game run forceload add 4086 8150
execute if score #preload switch.data matches 2 in switch:game run forceload add 4086 8214
execute if score #preload switch.data matches 2 in switch:game run forceload add 4150 8086
execute if score #preload switch.data matches 2 in switch:game run forceload add 4150 8214
execute if score #preload switch.data matches 2 in switch:game run forceload add 4214 8086
execute if score #preload switch.data matches 2 in switch:game run forceload add 4214 8150
execute if score #preload switch.data matches 2 in switch:game run forceload add 4214 8214
execute if score #preload switch.data matches 3 in switch:game run forceload add 4054 8054
execute if score #preload switch.data matches 3 in switch:game run forceload add 4054 8118
execute if score #preload switch.data matches 3 in switch:game run forceload add 4054 8182
execute if score #preload switch.data matches 3 in switch:game run forceload add 4054 8246
execute if score #preload switch.data matches 3 in switch:game run forceload add 4118 8054
execute if score #preload switch.data matches 3 in switch:game run forceload add 4118 8246
execute if score #preload switch.data matches 3 in switch:game run forceload add 4182 8054
execute if score #preload switch.data matches 3 in switch:game run forceload add 4182 8246
execute if score #preload switch.data matches 3 in switch:game run forceload add 4246 8054
execute if score #preload switch.data matches 3 in switch:game run forceload add 4246 8118
execute if score #preload switch.data matches 3 in switch:game run forceload add 4246 8182
execute if score #preload switch.data matches 3 in switch:game run forceload add 4246 8246

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/trials_run/preload 3t

