
#> switch:maps/survival/zonweeb_highschool/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/zonweeb_highschool/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"zonweeb_highschool",area:"-5969 -7923 -5905 -7859",camera:"-5885 -7884"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5885 -7884

execute if score #preload switch.data matches 0 in switch:game run forceload add -5937 -7891
execute if score #preload switch.data matches 1 in switch:game run forceload add -5969 -7923
execute if score #preload switch.data matches 1 in switch:game run forceload add -5969 -7859
execute if score #preload switch.data matches 1 in switch:game run forceload add -5905 -7923
execute if score #preload switch.data matches 1 in switch:game run forceload add -5905 -7859

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/zonweeb_highschool/preload 3t

