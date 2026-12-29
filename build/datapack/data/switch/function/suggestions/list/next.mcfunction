
#> switch:suggestions/list/next
#
# @within	switch:suggestions/list/main
#			switch:suggestions/list/next
#

execute store result score #done switch.data run data get storage switch:suggestions view.rest[0].done
execute if score #done switch.data = #shown switch.data run function switch:suggestions/list/add with storage switch:suggestions view.rest[0]
data remove storage switch:suggestions view.rest[0]
execute if data storage switch:suggestions view.rest[0] run function switch:suggestions/list/next

