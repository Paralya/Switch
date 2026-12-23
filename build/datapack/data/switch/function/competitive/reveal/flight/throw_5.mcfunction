
#> switch:competitive/reveal/flight/throw_5
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/flight/launch {slot:1}
#			switch:competitive/reveal/flight/launch {slot:2}
#			switch:competitive/reveal/flight/launch {slot:3}
#			switch:competitive/reveal/flight/launch {slot:4}
#			switch:competitive/reveal/flight/launch {slot:5}
#			switch:competitive/reveal/flight/launch {slot:6}
#			switch:competitive/reveal/flight/launch {slot:7}
#			switch:competitive/reveal/flight/launch {slot:8}
#
# @args		slot (int)
#

scoreboard players set #launching switch.competitive 1
$scoreboard players operation #carried switch.competitive = #5_$(slot) switch.competitive.tally
$scoreboard players operation #carried switch.competitive -= #sent_$(slot) switch.competitive
scoreboard players operation #carried switch.competitive < #unit switch.competitive
scoreboard players operation #least switch.competitive = #unit switch.competitive
scoreboard players operation #least switch.competitive *= #-1 switch.data
scoreboard players operation #carried switch.competitive > #least switch.competitive
$scoreboard players operation #sent_$(slot) switch.competitive += #carried switch.competitive

summon item_display 0.5 104 -2027.5 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.thrown","switch.reveal.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:paper",components:{"minecraft:item_model":"switch:immunity_necklace"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f]}}
$execute as @e[type=item_display,tag=switch.reveal.new,limit=1] run function switch:competitive/reveal/flight/prepare {slot:$(slot)}

