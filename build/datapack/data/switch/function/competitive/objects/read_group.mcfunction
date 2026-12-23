
#> switch:competitive/objects/read_group
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/objects/read with storage switch:competitive temp
#
# @args		group (unknown)
#

scoreboard players set #own_curse switch.competitive 0
$scoreboard players operation #own_curse switch.competitive += #group_$(group) switch.competitive.own_curse
scoreboard players set #own_double switch.competitive 0
$scoreboard players operation #own_double switch.competitive += #group_$(group) switch.competitive.own_double
scoreboard players set #own_triple switch.competitive 0
$scoreboard players operation #own_triple switch.competitive += #group_$(group) switch.competitive.own_triple
scoreboard players set #own_boost switch.competitive 0
$scoreboard players operation #own_boost switch.competitive += #group_$(group) switch.competitive.own_boost
scoreboard players set #own_halve switch.competitive 0
$scoreboard players operation #own_halve switch.competitive += #group_$(group) switch.competitive.own_halve
scoreboard players set #own_immunity switch.competitive 0
$scoreboard players operation #own_immunity switch.competitive += #group_$(group) switch.competitive.own_immunity
scoreboard players set #own_theft switch.competitive 0
$scoreboard players operation #own_theft switch.competitive += #group_$(group) switch.competitive.own_theft
scoreboard players set #own_hex switch.competitive 0
$scoreboard players operation #own_hex switch.competitive += #group_$(group) switch.competitive.own_hex
scoreboard players set #own_blessing switch.competitive 0
$scoreboard players operation #own_blessing switch.competitive += #group_$(group) switch.competitive.own_blessing
scoreboard players set #own_coup switch.competitive 0
$scoreboard players operation #own_coup switch.competitive += #group_$(group) switch.competitive.own_coup
scoreboard players set #hexed switch.competitive 0
$scoreboard players operation #hexed switch.competitive += #group_$(group) switch.competitive.hexed
scoreboard players set #blessed switch.competitive 0
$scoreboard players operation #blessed switch.competitive += #group_$(group) switch.competitive.blessed

