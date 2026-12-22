
#> switch:competitive/ceremony/show_2/step_183
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.5 1
scoreboard players add #finale_step switch.data 1

