
#> switch:competitive/reveal/flight/cut_bar
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/cut with storage switch:competitive temp.cut
#
# @args		x (unknown)
#			slot (unknown)
#

$summon block_display ~$(x) ~ ~0.05 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.cut"],teleport_duration:16,brightness:{sky:15,block:15},block_state:"purple_concrete"}
$data modify entity @e[tag=switch.reveal.cut,limit=1,sort=nearest] transformation set from entity @e[tag=switch.reveal.bar_$(slot),limit=1] transformation
$data modify entity @e[tag=switch.reveal.cut,limit=1,sort=nearest] block_state set from entity @e[tag=switch.reveal.bar_$(slot),limit=1] block_state
execute as @e[tag=switch.reveal.cut] run function switch:competitive/reveal/flight/cut_size
schedule function switch:competitive/reveal/flight/cut_fall 2t append

