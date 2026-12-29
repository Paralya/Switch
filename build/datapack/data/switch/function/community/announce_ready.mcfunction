
#> switch:community/announce_ready
#
# @within	switch:community/second
#			switch:community/announce_in_lobby
#

data modify storage switch:community announced set from storage switch:community ready
function switch:community/open_ready
execute as @a[scores={switch.lang=0..}] at @s run function switch:community/announce

