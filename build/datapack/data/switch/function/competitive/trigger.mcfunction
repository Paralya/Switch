
#> switch:competitive/trigger
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#

scoreboard players operation #value switch.competitive = @s switch.trigger.competitive
scoreboard players set @s switch.trigger.competitive 0
execute if score #value switch.competitive matches 5 run return run dialog clear @s
execute if score #value switch.competitive matches 100000..199999 run return run function switch:competitive/request/accept
execute if score #value switch.competitive matches 400000..499999 run return run function switch:competitive/request/refuse

execute unless entity @s[tag=switch.competitive.host] run return fail
execute if score #value switch.competitive matches 1 run return run function switch:competitive/dialog/home/main
execute if score #value switch.competitive matches 10 run return run function switch:competitive/dialog/home/main
execute if score #value switch.competitive matches 11 run return run function switch:competitive/dialog/settings/main
execute if score #value switch.competitive matches 12 run return run function switch:competitive/dialog/games/main
execute if score #value switch.competitive matches 13 run return run function switch:competitive/dialog/maps/main
execute if score #value switch.competitive matches 14 run return run function switch:competitive/dialog/profiles/main
execute if score #value switch.competitive matches 15 run return run function switch:competitive/dialog/players/main
execute if score #value switch.competitive matches 20 run return run function switch:competitive/open
execute if score #value switch.competitive matches 21 run return run function switch:competitive/launch
execute if score #value switch.competitive matches 22 run return run function switch:competitive/ask_last_game
execute if score #value switch.competitive matches 23 run return run function switch:competitive/dialog/close/main
execute if score #value switch.competitive matches 24 run return run function switch:competitive/close
execute if score #value switch.competitive matches 100..143 run return run function switch:competitive/config/toggle_game
execute if score #value switch.competitive matches 200..243 run return run function switch:competitive/config/game_maps
execute if score #value switch.competitive matches 300..399 run return run function switch:competitive/config/load_profile
execute if score #value switch.competitive matches 400..499 run return run function switch:competitive/config/ask_delete
execute if score #value switch.competitive matches 500..599 run return run function switch:competitive/config/overwrite_profile
execute if score #value switch.competitive matches 600..699 run return run function switch:competitive/config/delete_profile
execute if score #value switch.competitive matches 1000..44999 run return run function switch:competitive/config/toggle_map
execute if score #value switch.competitive matches 90000..99999 run return run function switch:competitive/config/save_settings
execute if score #value switch.competitive matches 200000..299999 run return run function switch:competitive/group/remove_by_host
execute if score #value switch.competitive matches 300000..399999 run return run function switch:competitive/group/add_by_host

