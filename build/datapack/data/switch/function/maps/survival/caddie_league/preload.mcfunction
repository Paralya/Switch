
#> switch:maps/survival/caddie_league/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/caddie_league/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"caddie_league",area:"-3889 6032 -3697 6224",camera:"-3850 6061"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3850 6061

execute if score #preload switch.data matches 0 in switch:game run forceload add -3793 6128
execute if score #preload switch.data matches 1 in switch:game run forceload add -3825 6096
execute if score #preload switch.data matches 1 in switch:game run forceload add -3825 6160
execute if score #preload switch.data matches 1 in switch:game run forceload add -3761 6096
execute if score #preload switch.data matches 1 in switch:game run forceload add -3761 6160
execute if score #preload switch.data matches 2 in switch:game run forceload add -3857 6064
execute if score #preload switch.data matches 2 in switch:game run forceload add -3857 6128
execute if score #preload switch.data matches 2 in switch:game run forceload add -3857 6192
execute if score #preload switch.data matches 2 in switch:game run forceload add -3793 6064
execute if score #preload switch.data matches 2 in switch:game run forceload add -3793 6192
execute if score #preload switch.data matches 2 in switch:game run forceload add -3729 6064
execute if score #preload switch.data matches 2 in switch:game run forceload add -3729 6128
execute if score #preload switch.data matches 2 in switch:game run forceload add -3729 6192
execute if score #preload switch.data matches 3 in switch:game run forceload add -3889 6032
execute if score #preload switch.data matches 3 in switch:game run forceload add -3889 6096
execute if score #preload switch.data matches 3 in switch:game run forceload add -3889 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add -3889 6224
execute if score #preload switch.data matches 3 in switch:game run forceload add -3825 6032
execute if score #preload switch.data matches 3 in switch:game run forceload add -3825 6224
execute if score #preload switch.data matches 3 in switch:game run forceload add -3761 6032
execute if score #preload switch.data matches 3 in switch:game run forceload add -3761 6224
execute if score #preload switch.data matches 3 in switch:game run forceload add -3697 6032
execute if score #preload switch.data matches 3 in switch:game run forceload add -3697 6096
execute if score #preload switch.data matches 3 in switch:game run forceload add -3697 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add -3697 6224

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/caddie_league/preload 3t

