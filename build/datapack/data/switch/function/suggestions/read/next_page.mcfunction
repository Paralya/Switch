
#> switch:suggestions/read/next_page
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:suggestions/read/main
#			switch:suggestions/read/next_page
#

data modify storage switch:suggestions dialog.body append value {"type": "minecraft:item", "item": {"id": "minecraft:paper", "components": {"minecraft:item_model": "switch:gui/suggestion_page"}}, "width": 1, "height": 184, "show_tooltip": false, "show_decorations": false, "description": {"contents": {"text": "", "color": "#3B2413", "shadow_color": 0}, "width": 122}}
data modify storage switch:suggestions dialog.body[-1].description.contents.text set from storage switch:suggestions view.pages[0].raw
data remove storage switch:suggestions view.pages[0]
execute if data storage switch:suggestions view.pages[0] run function switch:suggestions/read/next_page

