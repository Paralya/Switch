
#> switch:player/trigger/succes/entry
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#			switch:player/trigger/succes/main
#

# The player whose advancements are shown, the viewer when that player left
execute if score @s switch.trigger.succes matches 1 run scoreboard players operation @s switch.succes_of = @s switch.id
scoreboard players operation #player_id switch.id = @s switch.succes_of
tag @a remove switch.succes_shown
tag @a[predicate=switch:has_same_id] add switch.succes_shown
execute unless entity @a[tag=switch.succes_shown] run tag @s add switch.succes_shown

scoreboard players operation #succes_view switch.data = @s switch.trigger.succes
scoreboard players set @s switch.trigger.succes 0
scoreboard players operation #succes_category switch.data = #succes_view switch.data
scoreboard players operation #succes_category switch.data /= #100 switch.data
scoreboard players operation #succes_page switch.data = #succes_view switch.data
scoreboard players operation #succes_page switch.data %= #100 switch.data

execute if score #succes_view switch.data matches ..99 run scoreboard players set #succes_page switch.data 1
execute if score #succes_view switch.data matches ..99 run scoreboard players set #succes_category switch.data 2
execute if score #succes_view switch.data matches ..99 if score #engine_state switch.data matches 3 if entity @s[tag=!detached] unless data storage switch:main {current_game:""} run scoreboard players set #succes_category switch.data 0

# Entries of the view, and how many the player has
data modify storage switch:temp succes set value {entries:[]}
data modify storage switch:temp ids set value []
scoreboard players set #succes_done switch.data 0
execute if score #succes_category switch.data matches 0 run function switch:player/trigger/succes/mode_ids with storage switch:main
execute if score #succes_category switch.data matches 1 run data modify storage switch:temp ids set from storage switch:advancements categories.minigames
execute if score #succes_category switch.data matches 2 run data modify storage switch:temp ids set from storage switch:advancements categories.lobby
execute if score #succes_category switch.data matches 3 run data modify storage switch:temp ids set from storage switch:advancements categories.general
execute if data storage switch:temp ids[0] run function switch:player/trigger/succes/collect with storage switch:temp ids[0]
execute if score #succes_category switch.data matches 4 run function switch:community/menu

# Pages of 18 lines
execute store result score #succes_count switch.data if data storage switch:temp succes.entries[]
scoreboard players operation #succes_pages switch.data = #succes_count switch.data
scoreboard players add #succes_pages switch.data 17
scoreboard players operation #succes_pages switch.data /= #18 switch.data
execute if score #succes_pages switch.data matches 0 run scoreboard players set #succes_pages switch.data 1
execute if score #succes_page switch.data > #succes_pages switch.data run scoreboard players operation #succes_page switch.data = #succes_pages switch.data
execute if score #succes_page switch.data matches ..0 run scoreboard players set #succes_page switch.data 1

scoreboard players operation #succes_skip switch.data = #succes_page switch.data
scoreboard players remove #succes_skip switch.data 1
scoreboard players operation #succes_skip switch.data *= #18 switch.data
execute if score #succes_skip switch.data matches 1.. run function switch:player/trigger/succes/skip

function switch:player/translations/trigger_succes_header
scoreboard players set #succes_lines switch.data 18
execute if data storage switch:temp succes.entries[0] run function switch:player/trigger/succes/print

execute if score #succes_view switch.data matches ..99 run return run function switch:player/translations/trigger_succes_categories
scoreboard players operation #temp switch.data = #succes_category switch.data
scoreboard players operation #temp switch.data *= #100 switch.data
scoreboard players operation #temp switch.data += #succes_page switch.data
execute store result storage switch:temp succes.nav.prev int 1 run scoreboard players remove #temp switch.data 1
execute store result storage switch:temp succes.nav.next int 1 run scoreboard players add #temp switch.data 2
execute store result storage switch:temp succes.nav.page int 1 run scoreboard players get #succes_page switch.data
execute store result storage switch:temp succes.nav.pages int 1 run scoreboard players get #succes_pages switch.data
execute store result storage switch:temp succes.nav.prev_page int 1 run scoreboard players remove #succes_page switch.data 1
execute store result storage switch:temp succes.nav.next_page int 1 run scoreboard players add #succes_page switch.data 2
scoreboard players remove #succes_page switch.data 1
function switch:player/translations/trigger_succes_pages with storage switch:temp succes.nav

