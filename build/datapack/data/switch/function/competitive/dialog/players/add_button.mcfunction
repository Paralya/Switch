
#> switch:competitive/dialog/players/add_button
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/players/add_member with storage switch:competitive temp.button
#			switch:competitive/dialog/players/add_newcomer with storage switch:competitive temp.button
#
# @args		name (string)
#			detail (string)
#			color (string)
#			trigger (unknown)
#

$data modify storage switch:competitive dialog.actions append value {label:[{object:"player",player:{name:"$(name)"}},{text:" $(name) ",color:"$(color)"},{text:"$(detail)",color:"#D5DCE6"}],action:{type:"run_command",command:"/trigger switch.trigger.competitive set $(trigger)"}}

