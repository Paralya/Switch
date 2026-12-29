
#> switch:border/second
#
# @within	switch:modes/beat_the_kings/second
#			switch:modes/castagne/second
#			switch:modes/cigogne/second
#			switch:modes/protect_the_king/second
#

execute unless score #border switch.data matches 1 run return 0
execute if score #process_end switch.data matches 1.. run return 0
scoreboard players remove #border_wait switch.data 1

execute if score #border_wait switch.data matches 30 run function switch:border/warn
execute if score #border_wait switch.data matches 30 if score #border_half switch.data matches 18000.. run function switch:border/raise
execute if score #border_wait switch.data matches 0 unless score #border_half switch.data matches 18000.. run function switch:border/raise
execute if score #border_wait switch.data matches 0 run function switch:border/closing
execute if score #border_wait switch.data matches -2 run function switch:border/appeared
execute if score #border_wait switch.data matches ..-1 if score #border_half switch.data > #border_last switch.data run function switch:border/advance
execute if score #border_wait switch.data matches ..0 run function switch:border/check with storage switch:border zone

