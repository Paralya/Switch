
#> switch:competitive/ceremony/show_1/step_114
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.5 1
scoreboard players add #finale_step switch.data 1

