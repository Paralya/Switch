
#> switch:competitive/ceremony/show_1/step_4
#
# @within	switch:competitive/ceremony/show_1/tick
#

posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_1_freeze
posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_1_show
posteffect add @a[tag=switch.competitive.viewer] switch:competitive/thaw_1_opening
scoreboard players add #finale_step switch.data 1

