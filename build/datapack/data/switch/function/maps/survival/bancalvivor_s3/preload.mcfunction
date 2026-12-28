
#> switch:maps/survival/bancalvivor_s3/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/bancalvivor_s3/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"bancalvivor_s3",area:"2034 6033 2226 6225",camera:"2153 6120"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2153 6120

execute if score #preload switch.data matches 0 in switch:game run forceload add 2130 6129
execute if score #preload switch.data matches 1 in switch:game run forceload add 2098 6097
execute if score #preload switch.data matches 1 in switch:game run forceload add 2098 6161
execute if score #preload switch.data matches 1 in switch:game run forceload add 2162 6097
execute if score #preload switch.data matches 1 in switch:game run forceload add 2162 6161
execute if score #preload switch.data matches 2 in switch:game run forceload add 2066 6065
execute if score #preload switch.data matches 2 in switch:game run forceload add 2066 6129
execute if score #preload switch.data matches 2 in switch:game run forceload add 2066 6193
execute if score #preload switch.data matches 2 in switch:game run forceload add 2130 6065
execute if score #preload switch.data matches 2 in switch:game run forceload add 2130 6193
execute if score #preload switch.data matches 2 in switch:game run forceload add 2194 6065
execute if score #preload switch.data matches 2 in switch:game run forceload add 2194 6129
execute if score #preload switch.data matches 2 in switch:game run forceload add 2194 6193
execute if score #preload switch.data matches 3 in switch:game run forceload add 2034 6033
execute if score #preload switch.data matches 3 in switch:game run forceload add 2034 6097
execute if score #preload switch.data matches 3 in switch:game run forceload add 2034 6161
execute if score #preload switch.data matches 3 in switch:game run forceload add 2034 6225
execute if score #preload switch.data matches 3 in switch:game run forceload add 2098 6033
execute if score #preload switch.data matches 3 in switch:game run forceload add 2098 6225
execute if score #preload switch.data matches 3 in switch:game run forceload add 2162 6033
execute if score #preload switch.data matches 3 in switch:game run forceload add 2162 6225
execute if score #preload switch.data matches 3 in switch:game run forceload add 2226 6033
execute if score #preload switch.data matches 3 in switch:game run forceload add 2226 6097
execute if score #preload switch.data matches 3 in switch:game run forceload add 2226 6161
execute if score #preload switch.data matches 3 in switch:game run forceload add 2226 6225

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/bancalvivor_s3/preload 3t

