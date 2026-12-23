
#> switch:competitive/trigger
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#			switch:competitive/stalls/click
#

scoreboard players operation #value switch.competitive = @s switch.trigger.competitive
scoreboard players set @s switch.trigger.competitive 0
execute if score #value switch.competitive matches 5 run return run dialog clear @s
execute if score #value switch.competitive matches 100000..199999 run return run function switch:competitive/request/accept
execute if score #value switch.competitive matches 400000..499999 run return run function switch:competitive/request/refuse
execute if score #value switch.competitive matches 1 run return run function switch:competitive/shop/open
execute if score #value switch.competitive matches 30 run return run function switch:competitive/shop/open
execute if score #value switch.competitive matches 31 run return run function switch:competitive/shop/buy_point
execute if score #value switch.competitive matches 32 run return run function switch:competitive/shop/buy_curse
execute if score #value switch.competitive matches 33 run return run function switch:competitive/shop/buy_double
execute if score #value switch.competitive matches 34 run return run function switch:competitive/shop/buy_triple
execute if score #value switch.competitive matches 35 run return run function switch:competitive/shop/buy_boost
execute if score #value switch.competitive matches 36 run return run function switch:competitive/shop/buy_halve
execute if score #value switch.competitive matches 37 run return run function switch:competitive/shop/choose_receiver
execute if score #value switch.competitive matches 38 run return run function switch:competitive/vote/show
execute if score #value switch.competitive matches 25 run return run function switch:competitive/history/show
execute if score #value switch.competitive matches 500000..599999 run return run function switch:competitive/shop/choose_amount
execute if score #value switch.competitive matches 700000..799999 run return run function switch:competitive/shop/give
execute if score #value switch.competitive matches 39 run return run function switch:competitive/objects/main
execute if score #value switch.competitive matches 60..69 run return run function switch:competitive/objects/play
execute if score #value switch.competitive matches 600000..699999 run return run function switch:competitive/objects/use_curse
execute if score #value switch.competitive matches 41..49 run return run function switch:competitive/objects/use_boost
execute if score #value switch.competitive matches 51..59 run return run function switch:competitive/objects/use_halve
execute if score #value switch.competitive matches 71..79 run return run function switch:competitive/objects/use_immunity
execute if score #value switch.competitive matches 700..749 run return run function switch:competitive/objects/use_theft
execute if score #value switch.competitive matches 750..799 run return run function switch:competitive/objects/use_hex
execute if score #value switch.competitive matches 800..999 run return run function switch:competitive/objects/coup/choose

execute unless entity @s[tag=switch.competitive.host] run return fail
execute if score #value switch.competitive matches 10 run return run function switch:competitive/dialog/home/main
execute if score #value switch.competitive matches 11 run return run function switch:competitive/dialog/settings/main
execute if score #value switch.competitive matches 12 run return run function switch:competitive/dialog/games/main
execute if score #value switch.competitive matches 13 run return run function switch:competitive/dialog/maps/main
execute if score #value switch.competitive matches 14 run return run function switch:competitive/dialog/profiles/main
execute if score #value switch.competitive matches 15 run return run function switch:competitive/dialog/players/main
execute if score #value switch.competitive matches 20 run return run function switch:competitive/open
execute if score #value switch.competitive matches 21 run return run function switch:competitive/launch
execute if score #value switch.competitive matches 26 run return run function switch:competitive/force_launch
execute if score #value switch.competitive matches 22 run return run function switch:competitive/ask_last_game
execute if score #value switch.competitive matches 23 run return run function switch:competitive/dialog/close/main
execute if score #value switch.competitive matches 24 run return run function switch:competitive/close
execute if score #value switch.competitive matches 80 run return run function switch:competitive/config/lower_duration
execute if score #value switch.competitive matches 81 run return run function switch:competitive/config/lower_hide
execute if score #value switch.competitive matches 82 run return run function switch:competitive/config/lower_vote
execute if score #value switch.competitive matches 83 run return run function switch:competitive/config/lower_options
execute if score #value switch.competitive matches 84 run return run function switch:competitive/config/lower_size
execute if score #value switch.competitive matches 90 run return run function switch:competitive/config/raise_duration
execute if score #value switch.competitive matches 91 run return run function switch:competitive/config/raise_hide
execute if score #value switch.competitive matches 92 run return run function switch:competitive/config/raise_vote
execute if score #value switch.competitive matches 93 run return run function switch:competitive/config/raise_options
execute if score #value switch.competitive matches 94 run return run function switch:competitive/config/raise_size
execute if score #value switch.competitive matches 100..143 run return run function switch:competitive/config/toggle_game
execute if score #value switch.competitive matches 200..243 run return run function switch:competitive/config/game_maps
execute if score #value switch.competitive matches 300..399 run return run function switch:competitive/config/load_profile
execute if score #value switch.competitive matches 400..499 run return run function switch:competitive/config/ask_delete
execute if score #value switch.competitive matches 500..599 run return run function switch:competitive/config/overwrite_profile
execute if score #value switch.competitive matches 600..699 run return run function switch:competitive/config/delete_profile
execute if score #value switch.competitive matches 1000..44999 run return run function switch:competitive/config/toggle_map
execute if score #value switch.competitive matches 200000..299999 run return run function switch:competitive/group/remove_by_host
execute if score #value switch.competitive matches 300000..399999 run return run function switch:competitive/group/add_by_host

