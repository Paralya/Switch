
#> switch:prestige/ceremony/viewer/title
#
# @within	switch:prestige/ceremony/step_28 with storage switch:prestige ceremony
#
# @args		rank (unknown)
#

posteffect remove @a[tag=switch.prestige.seated] switch:prestige/opening
$posteffect add @a[tag=switch.prestige.seated] switch:prestige/stage_$(rank)

