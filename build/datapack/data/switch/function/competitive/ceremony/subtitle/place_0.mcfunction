
#> switch:competitive/ceremony/subtitle/place_0
#
# @within	switch:competitive/ceremony/show_1/step_112
#			switch:competitive/ceremony/show_1/step_132
#			switch:competitive/ceremony/show_1/step_147
#			switch:competitive/ceremony/show_1/step_287
#			switch:competitive/ceremony/show_1/step_367
#			switch:competitive/ceremony/show_2/step_181
#			switch:competitive/ceremony/show_2/step_201
#			switch:competitive/ceremony/show_2/step_216
#			switch:competitive/ceremony/show_2/step_356
#			switch:competitive/ceremony/show_2/step_436
#			switch:competitive/ceremony/show_3/step_250
#			switch:competitive/ceremony/show_3/step_270
#			switch:competitive/ceremony/show_3/step_285
#			switch:competitive/ceremony/show_3/step_425
#			switch:competitive/ceremony/show_3/step_505
#

execute store result score #finale_place switch.data run data get storage switch:competitive podium[0].place
execute if score #finale_place switch.data matches 1 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_0_1
execute if score #finale_place switch.data matches 2 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_0_2
execute if score #finale_place switch.data matches 3 as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/subtitle/say_place_0_3

