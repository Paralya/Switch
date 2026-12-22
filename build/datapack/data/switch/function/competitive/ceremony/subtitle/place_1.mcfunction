
#> switch:competitive/ceremony/subtitle/place_1
#
# @within	switch:competitive/ceremony/show_2/step_95
#			switch:competitive/ceremony/show_2/step_105
#			switch:competitive/ceremony/show_3/step_164
#			switch:competitive/ceremony/show_3/step_174
#

execute store result score #finale_place switch.data run data get storage switch:competitive podium[1].place
execute if score #finale_place switch.data matches 1 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_1_1
execute if score #finale_place switch.data matches 2 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_1_2
execute if score #finale_place switch.data matches 3 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_1_3

