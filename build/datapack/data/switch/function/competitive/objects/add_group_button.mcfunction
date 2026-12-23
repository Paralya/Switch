
#> switch:competitive/objects/add_group_button
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/list_group with storage switch:competitive temp.button
#
# @args		heads (unknown)
#			color (unknown)
#			name (unknown)
#			points (unknown)
#			trigger (unknown)
#

$data modify storage switch:competitive dialog.actions append value {label:["",$(heads),{text:" ■ ",color:"$(color)"},"$(name)",{text:"$(points)",color:"#D5DCE6"}],width:200,action:{type:"run_command",command:"/trigger switch.trigger.competitive set $(trigger)"}}

