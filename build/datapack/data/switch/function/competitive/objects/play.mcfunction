
#> switch:competitive/objects/play
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if score #value switch.competitive matches 60 run return run function switch:competitive/objects/choose_curse
execute if score #value switch.competitive matches 61 run return run function switch:competitive/objects/use_double
execute if score #value switch.competitive matches 62 run return run function switch:competitive/objects/use_triple
execute if score #value switch.competitive matches 63 run return run function switch:competitive/objects/choose_boost
execute if score #value switch.competitive matches 64 run return run function switch:competitive/objects/choose_halve
execute if score #value switch.competitive matches 65 run return run function switch:competitive/objects/choose_immunity
execute if score #value switch.competitive matches 66 run return run function switch:competitive/objects/choose_theft
execute if score #value switch.competitive matches 67 run return run function switch:competitive/objects/choose_hex
execute if score #value switch.competitive matches 68 run return run function switch:competitive/objects/use_blessing
execute if score #value switch.competitive matches 69 run return run function switch:competitive/objects/choose_coup

