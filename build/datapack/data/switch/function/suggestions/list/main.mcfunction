
#> switch:suggestions/list/main
#
# @within	switch:suggestions/menu
#			switch:suggestions/trigger
#			switch:suggestions/act
#

data modify storage switch:suggestions view set value {}
execute store result storage switch:suggestions view.waiting int 1 if data storage switch:suggestions list[{done:0b}]
execute store result storage switch:suggestions view.done int 1 if data storage switch:suggestions list[{done:1b}]
execute if score #shown switch.data matches 0 run function switch:suggestions/list/texts_waiting with storage switch:suggestions view
execute if score #shown switch.data matches 1 run function switch:suggestions/list/texts_done with storage switch:suggestions view

data modify storage switch:suggestions view.rest set from storage switch:suggestions list
execute if data storage switch:suggestions view.rest[0] run function switch:suggestions/list/next
function switch:suggestions/show with storage switch:suggestions

