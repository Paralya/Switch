
#> switch:competitive/vote/keep_variant
#
# @within	switch:competitive/vote/close with storage switch:main
#
# @args		current_game (unknown)
#			current_variant (unknown)
#

$data modify storage switch:competitive last set value "$(current_game)_$(current_variant)"

