
#> switch:suggestions/read/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:suggestions/act
#

execute if score #shown switch.data matches 0 run function switch:suggestions/read/texts_waiting with storage switch:suggestions view
execute if score #shown switch.data matches 1 run function switch:suggestions/read/texts_done with storage switch:suggestions view
execute if score #shown switch.data matches 2 run function switch:suggestions/read/texts_deleting with storage switch:suggestions view
data modify storage switch:suggestions dialog.title.extra[0] set from storage switch:suggestions view.title
data modify storage switch:suggestions dialog.body[0].contents[1].player.name set from storage switch:suggestions view.author
data modify storage switch:suggestions dialog.body[0].contents[3].text set from storage switch:suggestions view.author
execute unless score #shown switch.data matches 2 run function switch:suggestions/read/next_page
function switch:suggestions/show with storage switch:suggestions

