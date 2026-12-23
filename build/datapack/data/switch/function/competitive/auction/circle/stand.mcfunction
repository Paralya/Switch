
#> switch:competitive/auction/circle/stand
#
# @executed	as @a[tag=!detached,scores={switch.competitive.group=1}]
#
# @within	switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=1}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=2}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=3}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=4}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=5}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=6}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=7}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=8}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=9}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=10}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=11}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=12}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=13}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=14}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=15}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=16}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=17}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=18}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=19}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=20}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=21}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=22}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=23}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached,scores={switch.competitive.group=24}] ]
#			switch:competitive/auction/circle/gather [ as @a[tag=!detached] ]
#

execute if score #spot switch.competitive = #around switch.competitive run data modify storage switch:competitive temp.radius set value 4.8
execute if score #spot switch.competitive = #around switch.competitive run function switch:competitive/auction/circle/share
scoreboard players operation #angle switch.competitive = #spot switch.competitive
scoreboard players operation #angle switch.competitive *= #3600 switch.data
scoreboard players operation #angle switch.competitive /= #around switch.competitive
execute store result storage switch:competitive temp.angle double 0.1 run scoreboard players get #angle switch.competitive
scoreboard players add #spot switch.competitive 1
function switch:competitive/auction/circle/enter with storage switch:competitive temp

