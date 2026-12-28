
#> switch:modes/protect_the_king/joined
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/protect_the_king/calls/joined
#

execute if score #reconnect switch.data matches 0 run return run function switch:utils/classic_death

# Their king fell while they were away
execute if score #red_king switch.data matches 0 if entity @s[team=switch.temp.red] run function switch:utils/classic_death
execute if score #red_king switch.data matches 0 if entity @s[team=switch.temp.red_king] run function switch:utils/classic_death
execute if score #blue_king switch.data matches 0 if entity @s[team=switch.temp.blue] run function switch:utils/classic_death
execute if score #blue_king switch.data matches 0 if entity @s[team=switch.temp.blue_king] run function switch:utils/classic_death
execute if score #green_king switch.data matches 0 if entity @s[team=switch.temp.green] run function switch:utils/classic_death
execute if score #green_king switch.data matches 0 if entity @s[team=switch.temp.green_king] run function switch:utils/classic_death
execute if score #yellow_king switch.data matches 0 if entity @s[team=switch.temp.yellow] run function switch:utils/classic_death
execute if score #yellow_king switch.data matches 0 if entity @s[team=switch.temp.yellow_king] run function switch:utils/classic_death

