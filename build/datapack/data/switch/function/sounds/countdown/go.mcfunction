
#> switch:sounds/countdown/go
#
# @within	switch:modes/infected/second_start
#			switch:modes/moutron/second
#			switch:modes/panic_chase/second
#			switch:modes/thunder_spear/second
#			switch:modes/tnt_run/second
#

execute as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 1 1.4142
execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 0.7071
execute as @a[tag=!detached] at @s run playsound entity.firework_rocket.launch ambient @s ~ ~ ~ 0.7 1

