
#> switch:competitive/ceremony/show_3/step_23
#
# @within	switch:competitive/ceremony/show_3/tick
#

posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_3_freeze
posteffect remove @a[tag=switch.competitive.viewer] switch:competitive/thaw_3_opening
posteffect add @a[tag=switch.competitive.viewer] switch:competitive/thaw_3_show
scoreboard players add #finale_step switch.data 1

