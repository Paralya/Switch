
#> switch:prestige/ceremony/viewer/title
#
# @within	switch:prestige/ceremony/step_338 with storage switch:prestige ceremony
#
# @args		rank (unknown)
#			count (unknown)
#

$posteffect remove @a[tag=switch.prestige.seated] switch:prestige/opening_$(rank)_$(count)
$posteffect add @a[tag=switch.prestige.seated] switch:prestige/stage_$(rank)_$(count)

