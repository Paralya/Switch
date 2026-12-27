
#> switch:v2.0.1/load/confirm_load
#
# @within	switch:v2.0.1/load/valid_dependencies
#

# Confirm load
tellraw @a[tag=convention.debug] {"text":"[Loaded Switch v2.0.1]","color":"#2EFF8B"}
scoreboard players set #switch.loaded load.status 1
function switch:v2.0.1/load/set_items_storage

function switch:load

