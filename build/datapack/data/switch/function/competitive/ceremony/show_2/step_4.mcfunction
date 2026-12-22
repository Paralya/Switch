
#> switch:competitive/ceremony/show_2/step_4
#
# @within	switch:competitive/ceremony/show_2/tick
#

posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_freeze
posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_show
posteffect add @a[tag=switch.competitive.viewer] switch:competitive/thaw_2_opening
scoreboard players add #finale_step switch.data 1

