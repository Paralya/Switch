
#> switch:modes/_common/setup_teams_green_yellow
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/layers_4_teams/start {team:"temp"}
#			switch:modes/protect_the_king/start {team:"temp"}
#
# @args		team (string)
#

$team add switch.$(team).green {"text":"[Green]","color":"#2EFF8B"}
$team add switch.$(team).yellow {"text":"[Yellow]","color":"#FFE60A"}
$team modify switch.$(team).green color green
$team modify switch.$(team).yellow color yellow
$team modify switch.$(team).green prefix ["",{"text": "聉","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
$team modify switch.$(team).yellow prefix ["",{"text": "聊","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]

