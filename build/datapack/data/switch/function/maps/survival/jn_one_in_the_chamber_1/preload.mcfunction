
#> switch:maps/survival/jn_one_in_the_chamber_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_one_in_the_chamber_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_one_in_the_chamber_1",area:"-9993 10028 -9929 10092",camera:"-9931 10074"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9931 10074

execute if score #preload switch.data matches 0 in switch:game run forceload add -9961 10060
execute if score #preload switch.data matches 1 in switch:game run forceload add -9993 10028
execute if score #preload switch.data matches 1 in switch:game run forceload add -9993 10092
execute if score #preload switch.data matches 1 in switch:game run forceload add -9929 10028
execute if score #preload switch.data matches 1 in switch:game run forceload add -9929 10092

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jn_one_in_the_chamber_1/preload 3t

