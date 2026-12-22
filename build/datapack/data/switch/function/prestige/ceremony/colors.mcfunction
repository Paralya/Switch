
#> switch:prestige/ceremony/colors
#
# @within	switch:prestige/ceremony/start with storage switch:prestige ceremony
#
# @args		rank (unknown)
#

$data modify storage switch:prestige ceremony.accent set from storage switch:prestige accents[$(rank)]
$data modify storage switch:prestige ceremony.block set from storage switch:prestige blocks[$(rank)]
$data modify storage switch:prestige ceremony.badge set from storage switch:prestige badges[$(rank)]

