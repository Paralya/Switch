
#> switch:maps/survival/gay_shooter/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gay_shooter/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gay_shooter",area:"10035 -9971 10035 -9971",camera:"10060 -9984"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10060 -9984

execute if score #preload switch.data matches 0 in switch:game run forceload add 10035 -9971

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gay_shooter/preload 3t

