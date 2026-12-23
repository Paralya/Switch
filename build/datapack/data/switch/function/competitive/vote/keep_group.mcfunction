
#> switch:competitive/vote/keep_group
#
# @within	switch:competitive/vote/close with storage switch:main
#			switch:competitive/objects/coup/end with storage switch:main
#
# @args		current_game (unknown)
#

$data modify storage switch:main current_group set from storage switch:main minigames[{id:"$(current_game)"}].group

