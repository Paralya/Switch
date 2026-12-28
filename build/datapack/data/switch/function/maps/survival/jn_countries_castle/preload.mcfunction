
#> switch:maps/survival/jn_countries_castle/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_countries_castle/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_countries_castle",area:"-1972 10028 -1908 10092",camera:"-1967 10105"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1967 10105

execute if score #preload switch.data matches 0 in switch:game run forceload add -1940 10060
execute if score #preload switch.data matches 1 in switch:game run forceload add -1972 10028
execute if score #preload switch.data matches 1 in switch:game run forceload add -1972 10092
execute if score #preload switch.data matches 1 in switch:game run forceload add -1908 10028
execute if score #preload switch.data matches 1 in switch:game run forceload add -1908 10092

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jn_countries_castle/preload 3t

