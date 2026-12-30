
#> switch:player/trigger/enable
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#			switch:player/trigger/reset
#

scoreboard players enable @s switch.trigger.lang
scoreboard players enable @s switch.trigger.help
scoreboard players enable @s switch.trigger.money
scoreboard players enable @s switch.trigger.game_vote
scoreboard players enable @s switch.trigger.stats
scoreboard players enable @s switch.trigger.changelog
scoreboard players enable @s switch.trigger.detach
scoreboard players enable @s switch.trigger.attach
scoreboard players enable @s switch.trigger.shop
scoreboard players enable @s switch.trigger.tutorial
scoreboard players enable @s switch.trigger.succes
scoreboard players enable @s switch.trigger.rating
scoreboard players enable @s switch.trigger.night_vision
scoreboard players enable @s switch.trigger.music
scoreboard players enable @s switch.trigger.coupdetat
scoreboard players enable @s switch.trigger.competitive
scoreboard players enable @s switch.trigger.suggestions
execute unless score @s switch.trigger.coupdetat_vote matches -1..1 run scoreboard players enable @s switch.trigger.coupdetat_vote

