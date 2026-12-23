
#> switch:competitive/auction/circle/gather
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/bids/open
#

execute store result score #standing switch.competitive if entity @a[tag=!detached]
data modify storage switch:competitive temp.radius set value 7
function switch:competitive/auction/circle/share
execute as @a[tag=!detached,scores={switch.competitive.group=1}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=2}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=3}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=4}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=5}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=6}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=7}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=8}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=9}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=10}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=11}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=12}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=13}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=14}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=15}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=16}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=17}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=18}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=19}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=20}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=21}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=22}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=23}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached,scores={switch.competitive.group=24}] run function switch:competitive/auction/circle/stand
execute as @a[tag=!detached] unless score @s switch.competitive.group matches 1.. run function switch:competitive/auction/circle/stand

