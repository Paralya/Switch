
#> switch:competitive/dialog/game_maps/add_button
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/game_maps/add with storage switch:competitive temp.button
#
# @args		mark (unknown)
#			label (unknown)
#			trigger (unknown)
#

$data modify storage switch:competitive dialog.actions append value {label:["",$(mark),{text:"$(label)"}],width:150,action:{type:"run_command",command:"/trigger switch.trigger.competitive set $(trigger)"}}

