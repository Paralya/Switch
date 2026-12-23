
#> switch:competitive/signs/choose
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/open
#			switch:competitive/intermission
#

execute store result score #reading_0 switch.competitive if entity @a[tag=!detached,scores={switch.lang=0}]
execute store result score #reading_1 switch.competitive if entity @a[tag=!detached,scores={switch.lang=1}]
execute store success score #sign_lang switch.competitive if score #reading_1 switch.competitive > #reading_0 switch.competitive

