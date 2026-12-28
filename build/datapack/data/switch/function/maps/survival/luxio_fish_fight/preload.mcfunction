
#> switch:maps/survival/luxio_fish_fight/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/luxio_fish_fight/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"luxio_fish_fight",area:"-9972 -11972 -9972 -11972",camera:"-9988 -11981"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9988 -11981

execute if score #preload switch.data matches 0 in switch:game run forceload add -9972 -11972

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/luxio_fish_fight/preload 3t

