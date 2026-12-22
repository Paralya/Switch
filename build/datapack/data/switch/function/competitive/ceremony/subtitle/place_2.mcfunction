
#> switch:competitive/ceremony/subtitle/place_2
#
# @within	switch:competitive/ceremony/show_3/step_88
#			switch:competitive/ceremony/show_3/step_98
#

execute store result score #finale_place switch.data run data get storage switch:competitive podium[2].place
execute if score #finale_place switch.data matches 1 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_2_1
execute if score #finale_place switch.data matches 2 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_2_2
execute if score #finale_place switch.data matches 3 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_2_3

