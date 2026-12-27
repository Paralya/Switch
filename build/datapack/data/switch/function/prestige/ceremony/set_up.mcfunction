
#> switch:prestige/ceremony/set_up
#
# @within	switch:prestige/ceremony/start with storage switch:prestige ceremony
#
# @args		count (unknown)
#			rank (unknown)
#

$data modify storage switch:prestige formation set from storage switch:prestige formations[$(count)]
$data modify storage switch:prestige ceremony.accent set from storage switch:prestige accents[$(rank)]
$data modify storage switch:prestige ceremony.effect set value "prestige/stage_$(rank)"
$execute if score #mixed_levels switch.data matches 1 run data modify storage switch:prestige ceremony.effect set value "prestige/mixed_$(rank)"

