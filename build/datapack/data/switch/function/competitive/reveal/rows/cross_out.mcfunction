
#> switch:competitive/reveal/rows/cross_out
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_5 {slot:$(slot),index:$(index)}
#
# @args		slot (unknown)
#			index (unknown)
#

$data modify entity @e[tag=switch.reveal.number_$(slot),limit=1] text set value {text:'0',color:'#8E98A8',bold:true}
$data modify entity @e[tag=switch.reveal.badge_$(slot),limit=1] text set value ["", {"text": "耧","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}]
$execute if score #sign_lang switch.competitive matches 0 run data modify entity @e[tag=switch.reveal.name_$(slot),limit=1] text set value ["",{nbt:"selections[$(index)].display_name_fr.text",storage:"switch:main",interpret:true,color:"#8E98A8",strikethrough:true},"\n",{nbt:"filler",storage:"switch:competitive",interpret:true}]
$execute if score #sign_lang switch.competitive matches 1 run data modify entity @e[tag=switch.reveal.name_$(slot),limit=1] text set value ["",{nbt:"selections[$(index)].display_name_en.text",storage:"switch:main",interpret:true,color:"#8E98A8",strikethrough:true},"\n",{nbt:"filler",storage:"switch:competitive",interpret:true}]

