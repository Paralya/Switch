
#> switch:competitive/reveal/winner/close_row
#
# @within	switch:competitive/reveal/winner/close {slot:1}
#			switch:competitive/reveal/winner/close {slot:2}
#			switch:competitive/reveal/winner/close {slot:3}
#			switch:competitive/reveal/winner/close {slot:4}
#			switch:competitive/reveal/winner/close {slot:5}
#			switch:competitive/reveal/winner/close {slot:6}
#			switch:competitive/reveal/winner/close {slot:7}
#			switch:competitive/reveal/winner/close {slot:8}
#
# @args		slot (int)
#

$scoreboard players set #to_open_$(slot) switch.competitive 0
$scoreboard players add #to_place_$(slot) switch.competitive 5000
execute as @a[tag=!detached] at @s run playsound minecraft:block.iron_trapdoor.close ambient @s ~ ~ ~ 0.4 1.2

