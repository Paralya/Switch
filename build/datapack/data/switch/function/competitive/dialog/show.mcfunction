
#> switch:competitive/dialog/show
#
# @within	switch:competitive/dialog/home/main
#			switch:competitive/dialog/close/main
#			switch:competitive/dialog/settings/main
#			switch:competitive/dialog/games/main
#			switch:competitive/dialog/maps/main
#			switch:competitive/dialog/game_maps/main
#			switch:competitive/dialog/profiles/main
#			switch:competitive/dialog/overwrite/main
#			switch:competitive/dialog/delete/main
#			switch:competitive/dialog/launch/main
#			switch:competitive/dialog/players/main
#			switch:competitive/dialog/shop/main
#			switch:competitive/dialog/choose_receiver/main
#			switch:competitive/dialog/amounts/main
#			switch:competitive/dialog/objects/main
#			switch:competitive/dialog/choose_curse/main
#			switch:competitive/dialog/choose_boost/main
#			switch:competitive/dialog/choose_halve/main
#			switch:competitive/dialog/choose_immunity/main
#			switch:competitive/dialog/choose_theft/main
#			switch:competitive/dialog/choose_hex/main
#			switch:competitive/dialog/choose_coup/main
#

execute if score @s switch.lang matches 0 run execute if score @s switch.competitive.at_stall matches 1 if data storage switch:competitive dialog.exit_action.action{command:"/trigger switch.trigger.competitive set 30"} run data modify storage switch:competitive dialog.exit_action set value {"label": "Fermer", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}
execute if score @s switch.lang matches 1 run execute if score @s switch.competitive.at_stall matches 1 if data storage switch:competitive dialog.exit_action.action{command:"/trigger switch.trigger.competitive set 30"} run data modify storage switch:competitive dialog.exit_action set value {"label": "Close", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}
function switch:competitive/dialog/send with storage switch:competitive

