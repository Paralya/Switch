
#> switch:modes/_common/finish_regeneration
#
# @within	switch:modes/_common/finish_regeneration {map:"$(map)"}
#			switch:modes/block_party/start {map:"block_party"}
#			switch:modes/sus_ouistiti/start {map:"sos_ouistiti"}
#
# @args		map (string)
#

$function switch:maps/survival/$(map)/regenerate
$execute if score #rg_$(map) switch.data matches 1.. run function switch:modes/_common/finish_regeneration {map:"$(map)"}

