
#> switch:prestige/stage/unfold
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_69 with storage switch:prestige formation [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#
# @args		badge_overshoot (unknown)
#			gem (unknown)
#			gem_orbit (unknown)
#

$execute as @e[type=item_display,tag=switch.prestige.badge,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:9,transformation:{scale:[$(badge_overshoot)f,$(badge_overshoot)f,$(badge_overshoot)f],translation:[0f,0f,0f]}}
$execute as @e[type=item_display,tag=switch.prestige.gem,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:24,transformation:{scale:[$(gem)f,$(gem)f,$(gem)f],translation:[$(gem_orbit)f,0f,0f]}}

