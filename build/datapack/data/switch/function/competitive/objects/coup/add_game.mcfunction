
#> switch:competitive/objects/coup/add_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/list with storage switch:competitive temp
#
# @args		trigger (unknown)
#

$data modify storage switch:competitive temp.button set value {label:"",width:122,action:{type:"run_command",command:"/trigger switch.trigger.competitive set $(trigger)"}}
execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.button.label set from storage switch:competitive temp.entries[0].display_name_fr
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.button.label set from storage switch:competitive temp.entries[0].display_name_en
data modify storage switch:competitive dialog.actions append from storage switch:competitive temp.button

