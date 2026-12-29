
#> switch:suggestions/changed
#
# @executed	as the player & at current position
#
# @within	switch:engine/signals/inventory_changed
#

data modify storage switch:suggestions temp set value {}
execute store result storage switch:suggestions temp.id int 1 run scoreboard players get @s switch.id
data modify storage switch:suggestions temp.book set from entity @s Inventory[{Slot:7b}].components
execute if items entity @s hotbar.7 written_book run return run function switch:suggestions/sign

data modify storage switch:suggestions temp.pages set from storage switch:suggestions temp.book."minecraft:writable_book_content".pages
function switch:suggestions/save_draft with storage switch:suggestions temp

