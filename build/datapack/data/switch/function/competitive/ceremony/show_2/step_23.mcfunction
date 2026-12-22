
#> switch:competitive/ceremony/show_2/step_23
#
# @within	switch:competitive/ceremony/show_2/tick
#

posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_freeze
posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_opening
posteffect add @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_show
scoreboard players add #finale_step switch.data 1

