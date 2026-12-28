
#> switch:maps/survival/charly_murder_2018/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/charly_murder_2018/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"charly_murder_2018",area:"-7974 10026 -7974 10026",camera:"-7982 10022"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7982 10022

execute if score #preload switch.data matches 0 in switch:game run forceload add -7974 10026

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/charly_murder_2018/preload 3t

