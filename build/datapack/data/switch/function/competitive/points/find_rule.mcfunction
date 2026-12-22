
#> switch:competitive/points/find_rule
#
# @within	switch:competitive/points/capture with storage switch:main
#
# @args		current_game (unknown)
#

$data modify storage switch:competitive temp.rule set from storage switch:competitive entries[{id:"$(current_game)"}].rule

