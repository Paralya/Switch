
#> switch:maps/survival/hills_land/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/hills_land/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"hills_land",area:"6915 -5375 7107 -5183",camera:"6968 -5304"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6968 -5304

execute if score #preload switch.data matches 0 in switch:game run forceload add 7011 -5279
execute if score #preload switch.data matches 1 in switch:game run forceload add 6979 -5311
execute if score #preload switch.data matches 1 in switch:game run forceload add 6979 -5247
execute if score #preload switch.data matches 1 in switch:game run forceload add 7043 -5311
execute if score #preload switch.data matches 1 in switch:game run forceload add 7043 -5247
execute if score #preload switch.data matches 2 in switch:game run forceload add 6947 -5343
execute if score #preload switch.data matches 2 in switch:game run forceload add 6947 -5279
execute if score #preload switch.data matches 2 in switch:game run forceload add 6947 -5215
execute if score #preload switch.data matches 2 in switch:game run forceload add 7011 -5343
execute if score #preload switch.data matches 2 in switch:game run forceload add 7011 -5215
execute if score #preload switch.data matches 2 in switch:game run forceload add 7075 -5343
execute if score #preload switch.data matches 2 in switch:game run forceload add 7075 -5279
execute if score #preload switch.data matches 2 in switch:game run forceload add 7075 -5215
execute if score #preload switch.data matches 3 in switch:game run forceload add 6915 -5375
execute if score #preload switch.data matches 3 in switch:game run forceload add 6915 -5311
execute if score #preload switch.data matches 3 in switch:game run forceload add 6915 -5247
execute if score #preload switch.data matches 3 in switch:game run forceload add 6915 -5183
execute if score #preload switch.data matches 3 in switch:game run forceload add 6979 -5375
execute if score #preload switch.data matches 3 in switch:game run forceload add 6979 -5183
execute if score #preload switch.data matches 3 in switch:game run forceload add 7043 -5375
execute if score #preload switch.data matches 3 in switch:game run forceload add 7043 -5183
execute if score #preload switch.data matches 3 in switch:game run forceload add 7107 -5375
execute if score #preload switch.data matches 3 in switch:game run forceload add 7107 -5311
execute if score #preload switch.data matches 3 in switch:game run forceload add 7107 -5247
execute if score #preload switch.data matches 3 in switch:game run forceload add 7107 -5183

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/hills_land/preload 3t

