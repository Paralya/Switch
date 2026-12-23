
#> switch:competitive/reveal/rows/move_row
#
# @within	switch:competitive/reveal/rows/move {slot:1}
#			switch:competitive/reveal/rows/move {slot:2}
#			switch:competitive/reveal/rows/move {slot:3}
#			switch:competitive/reveal/rows/move {slot:4}
#			switch:competitive/reveal/rows/move {slot:5}
#			switch:competitive/reveal/rows/move {slot:6}
#			switch:competitive/reveal/rows/move {slot:7}
#			switch:competitive/reveal/rows/move {slot:8}
#
# @args		slot (int)
#

$scoreboard players operation #pull switch.competitive = #to_place_$(slot) switch.competitive
$scoreboard players operation #pull switch.competitive -= #place_$(slot) switch.competitive
scoreboard players operation #pull switch.competitive *= #8 switch.data
$scoreboard players operation #v_place_$(slot) switch.competitive *= #65 switch.data
$scoreboard players operation #v_place_$(slot) switch.competitive += #pull switch.competitive
$scoreboard players operation #v_place_$(slot) switch.competitive /= #100 switch.data
$scoreboard players operation #place_$(slot) switch.competitive += #v_place_$(slot) switch.competitive
$scoreboard players operation #pull switch.competitive = #to_bar_$(slot) switch.competitive
$scoreboard players operation #pull switch.competitive -= #bar_$(slot) switch.competitive
scoreboard players operation #pull switch.competitive *= #20 switch.data
$scoreboard players operation #v_bar_$(slot) switch.competitive *= #50 switch.data
$scoreboard players operation #v_bar_$(slot) switch.competitive += #pull switch.competitive
$scoreboard players operation #v_bar_$(slot) switch.competitive /= #100 switch.data
$scoreboard players operation #bar_$(slot) switch.competitive += #v_bar_$(slot) switch.competitive
$scoreboard players operation #pull switch.competitive = #to_open_$(slot) switch.competitive
$scoreboard players operation #pull switch.competitive -= #open_$(slot) switch.competitive
scoreboard players operation #pull switch.competitive *= #12 switch.data
$scoreboard players operation #v_open_$(slot) switch.competitive *= #55 switch.data
$scoreboard players operation #v_open_$(slot) switch.competitive += #pull switch.competitive
$scoreboard players operation #v_open_$(slot) switch.competitive /= #100 switch.data
$scoreboard players operation #open_$(slot) switch.competitive += #v_open_$(slot) switch.competitive

$data modify storage switch:competitive temp.pose.slot set value $(slot)
$execute unless score #v_place_$(slot) switch.competitive matches 0 run function switch:competitive/reveal/rows/place {slot:$(slot)}
scoreboard players set #moving switch.competitive 0
$execute unless score #v_bar_$(slot) switch.competitive matches 0 run scoreboard players set #moving switch.competitive 1
$execute unless score #v_open_$(slot) switch.competitive matches 0 run scoreboard players set #moving switch.competitive 2
$execute if score #moving switch.competitive matches 1.. run function switch:competitive/reveal/rows/pose {slot:$(slot)}

