
#> switch:competitive/objects/add_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_boost/main {index:0,trigger:41}
#			switch:competitive/dialog/choose_boost/main {index:1,trigger:42}
#			switch:competitive/dialog/choose_boost/main {index:2,trigger:43}
#			switch:competitive/dialog/choose_boost/main {index:3,trigger:44}
#			switch:competitive/dialog/choose_boost/main {index:4,trigger:45}
#			switch:competitive/dialog/choose_boost/main {index:5,trigger:46}
#			switch:competitive/dialog/choose_boost/main {index:6,trigger:47}
#			switch:competitive/dialog/choose_boost/main {index:7,trigger:48}
#			switch:competitive/dialog/choose_halve/main {index:0,trigger:51}
#			switch:competitive/dialog/choose_halve/main {index:1,trigger:52}
#			switch:competitive/dialog/choose_halve/main {index:2,trigger:53}
#			switch:competitive/dialog/choose_halve/main {index:3,trigger:54}
#			switch:competitive/dialog/choose_halve/main {index:4,trigger:55}
#			switch:competitive/dialog/choose_halve/main {index:5,trigger:56}
#			switch:competitive/dialog/choose_halve/main {index:6,trigger:57}
#			switch:competitive/dialog/choose_halve/main {index:7,trigger:58}
#			switch:competitive/dialog/choose_immunity/main {index:0,trigger:71}
#			switch:competitive/dialog/choose_immunity/main {index:1,trigger:72}
#			switch:competitive/dialog/choose_immunity/main {index:2,trigger:73}
#			switch:competitive/dialog/choose_immunity/main {index:3,trigger:74}
#			switch:competitive/dialog/choose_immunity/main {index:4,trigger:75}
#			switch:competitive/dialog/choose_immunity/main {index:5,trigger:76}
#			switch:competitive/dialog/choose_immunity/main {index:6,trigger:77}
#			switch:competitive/dialog/choose_immunity/main {index:7,trigger:78}
#
# @args		trigger (int)
#			index (int)
#

$data modify storage switch:competitive temp.button set value {label:"",width:200,action:{type:"run_command",command:"/trigger switch.trigger.competitive set $(trigger)"}}
$execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.button.label set from storage switch:main selections[$(index)].display_name_fr
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.button.label set from storage switch:main selections[$(index)].display_name_en
data modify storage switch:competitive dialog.actions append from storage switch:competitive temp.button

