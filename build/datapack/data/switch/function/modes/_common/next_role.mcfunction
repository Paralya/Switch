
#> switch:modes/_common/next_role
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/beat_the_kings/roles/main {deal:"small",roles:5}
#			switch:modes/capture_the_flag/roles/main {deal:"equal",roles:2}
#			switch:modes/fish_fight/teams_tp/teams {deal:"equal",roles:2}
#			switch:modes/gay_shooter/roles {deal:"small",roles:4}
#			switch:modes/glassrunner/start/team {deal:"equal",roles:2}
#			switch:modes/laser_game/teleport_players {deal:"equal",roles:2}
#			switch:modes/layers_2_teams/team_and_give {deal:"equal",roles:2}
#			switch:modes/layers_4_teams/team_and_give {deal:"equal",roles:4}
#			switch:modes/panic_chase/roles {deal:"small",roles:6}
#			switch:modes/protect_the_king/roles {deal:"equal",roles:$(teams)}
#			switch:modes/rush_the_point/roles/main {deal:"equal",roles:2}
#			switch:modes/sheepwars/team_and_give {deal:"equal",roles:2}
#			switch:modes/spectres_game/percentage/follow_group {deal:"small",roles:3}
#
# @args		deal (string)
#			roles (int)
#

$execute if score #state switch.competitive matches 2 run return run function switch:competitive/camps/$(deal) {roles:$(roles)}
scoreboard players add #next_role switch.data 1
$execute unless score #next_role switch.data matches 1..$(roles) run scoreboard players set #next_role switch.data 1

