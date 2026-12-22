
#> switch:competitive/reveal/flight/throw_0
#
# @executed	in switch:competitive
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
$scoreboard players operation #carried switch.competitive = #0_$(slot) switch.competitive.tally
$scoreboard players operation #carried switch.competitive -= #sent_$(slot) switch.competitive
scoreboard players operation #carried switch.competitive < #unit switch.competitive
scoreboard players operation #least switch.competitive = #unit switch.competitive
scoreboard players operation #least switch.competitive *= #-1 switch.data
scoreboard players operation #carried switch.competitive > #least switch.competitive
$scoreboard players operation #sent_$(slot) switch.competitive += #carried switch.competitive

summon item_display 0.5 104 -27.5 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.thrown","switch.reveal.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:paper"},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f]}}
$execute if score #anonymous switch.competitive matches 0 as @a[tag=!detached,tag=!switch.reveal.flown,scores={switch.trigger.game_vote=-$(slot)},limit=1] run function switch:competitive/reveal/flight/wear
$execute as @e[type=item_display,tag=switch.reveal.new,limit=1] run function switch:competitive/reveal/flight/prepare {slot:$(slot)}

