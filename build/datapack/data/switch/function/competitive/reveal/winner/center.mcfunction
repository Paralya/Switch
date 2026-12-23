
#> switch:competitive/reveal/winner/center
#
# @within	switch:competitive/reveal/winner/step_5 with storage switch:competitive temp.winner
#
# @args		slot (unknown)
#

$execute if score #layout switch.competitive matches 0 run scoreboard players set #to_place_$(slot) switch.competitive 13141
$execute if score #layout switch.competitive matches 1 run scoreboard players set #to_place_$(slot) switch.competitive 23980

