
# Imports
from stewbeet import Mem, write_function

from .themes import THEMES


def write_preparation() -> None:
	""" The theme vote, during which the plots are given and prepared. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/build_battle"
	translations: str = f"{path}/translations"

	# /preparation/check_player_vote
	write_function(f"{path}/preparation/check_player_vote", f"""
# Get new vote
scoreboard players set #new_vote {ns}.data 0
execute if score #new_vote {ns}.data matches 0 unless items entity @s inventory.11 * run scoreboard players set #new_vote {ns}.data 1
execute if score #new_vote {ns}.data matches 0 unless items entity @s inventory.12 * run scoreboard players set #new_vote {ns}.data 2
execute if score #new_vote {ns}.data matches 0 unless items entity @s inventory.13 * run scoreboard players set #new_vote {ns}.data 3
execute if score #new_vote {ns}.data matches 0 unless items entity @s inventory.14 * run scoreboard players set #new_vote {ns}.data 4
execute if score #new_vote {ns}.data matches 0 unless items entity @s inventory.15 * run scoreboard players set #new_vote {ns}.data 5

# Remove one vote from the old vote
execute if score @s {ns}.temp.theme_vote matches 1 run scoreboard players remove #vote_theme_1 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 2 run scoreboard players remove #vote_theme_2 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 3 run scoreboard players remove #vote_theme_3 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 4 run scoreboard players remove #vote_theme_4 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 5 run scoreboard players remove #vote_theme_5 {ns}.data 1

# Increase the vote
execute if score #new_vote {ns}.data matches 1.. run scoreboard players operation @s {ns}.temp.theme_vote = #new_vote {ns}.data
execute if score @s {ns}.temp.theme_vote matches 1 run scoreboard players add #vote_theme_1 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 2 run scoreboard players add #vote_theme_2 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 3 run scoreboard players add #vote_theme_3 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 4 run scoreboard players add #vote_theme_4 {ns}.data 1
execute if score @s {ns}.temp.theme_vote matches 5 run scoreboard players add #vote_theme_5 {ns}.data 1

# Clear to remove held item
function {ns}:cosmetics/hats/clear_inventory
""")

	# /preparation/display_themes
	write_function(f"{path}/preparation/display_themes", f"""
## Place the papers in a shulker box with their name
setblock 0 5 0 air
setblock 0 5 0 yellow_shulker_box
item replace block 0 5 0 container.0 with paper[item_name={{"text":"","color":"yellow","italic":false}},lore=[""]]
item replace block 0 5 0 container.1 with paper[item_name={{"text":"","color":"yellow","italic":false}},lore=[""]]
item replace block 0 5 0 container.2 with paper[item_name={{"text":"","color":"yellow","italic":false}},lore=[""]]
item replace block 0 5 0 container.3 with paper[item_name={{"text":"","color":"yellow","italic":false}},lore=[""]]
item replace block 0 5 0 container.4 with paper[item_name={{"text":"","color":"yellow","italic":false}},lore=[""]]

# French
execute if score @s {ns}.lang matches 0 run data modify block 0 5 0 Items[0].components."minecraft:item_name".text set from storage {ns}:main themes.theme1.fr
execute if score @s {ns}.lang matches 0 run data modify block 0 5 0 Items[1].components."minecraft:item_name".text set from storage {ns}:main themes.theme2.fr
execute if score @s {ns}.lang matches 0 run data modify block 0 5 0 Items[2].components."minecraft:item_name".text set from storage {ns}:main themes.theme3.fr
execute if score @s {ns}.lang matches 0 run data modify block 0 5 0 Items[3].components."minecraft:item_name".text set from storage {ns}:main themes.theme4.fr
execute if score @s {ns}.lang matches 0 run data modify block 0 5 0 Items[4].components."minecraft:item_name".text set from storage {ns}:main themes.theme5.fr

# English
execute if score @s {ns}.lang matches 1 run data modify block 0 5 0 Items[0].components."minecraft:item_name".text set from storage {ns}:main themes.theme1.en
execute if score @s {ns}.lang matches 1 run data modify block 0 5 0 Items[1].components."minecraft:item_name".text set from storage {ns}:main themes.theme2.en
execute if score @s {ns}.lang matches 1 run data modify block 0 5 0 Items[2].components."minecraft:item_name".text set from storage {ns}:main themes.theme3.en
execute if score @s {ns}.lang matches 1 run data modify block 0 5 0 Items[3].components."minecraft:item_name".text set from storage {ns}:main themes.theme4.en
execute if score @s {ns}.lang matches 1 run data modify block 0 5 0 Items[4].components."minecraft:item_name".text set from storage {ns}:main themes.theme5.en


# Change the paper Count depending on their number of votes
execute if score #vote_theme_1 {ns}.data matches 1.. store result block 0 5 0 Items[0].count int 1 run scoreboard players get #vote_theme_1 {ns}.data
execute if score #vote_theme_2 {ns}.data matches 1.. store result block 0 5 0 Items[1].count int 1 run scoreboard players get #vote_theme_2 {ns}.data
execute if score #vote_theme_3 {ns}.data matches 1.. store result block 0 5 0 Items[2].count int 1 run scoreboard players get #vote_theme_3 {ns}.data
execute if score #vote_theme_4 {ns}.data matches 1.. store result block 0 5 0 Items[3].count int 1 run scoreboard players get #vote_theme_4 {ns}.data
execute if score #vote_theme_5 {ns}.data matches 1.. store result block 0 5 0 Items[4].count int 1 run scoreboard players get #vote_theme_5 {ns}.data

## Change the paper lore depending on their number of votes
# 1
data modify storage {ns}:main input set value {{Slot:0b, count:0, plurial:""}}
execute store result storage {ns}:main input.count int 1 run scoreboard players get #vote_theme_1 {ns}.data
execute if score #vote_theme_1 {ns}.data matches 2.. run data modify storage {ns}:main input.plurial set value "s"
function {path}/preparation/display_themes_macro with storage {ns}:main input
# 2
data modify storage {ns}:main input set value {{Slot:1b, count:0, plurial:""}}
execute store result storage {ns}:main input.count int 1 run scoreboard players get #vote_theme_2 {ns}.data
execute if score #vote_theme_2 {ns}.data matches 2.. run data modify storage {ns}:main input.plurial set value "s"
function {path}/preparation/display_themes_macro with storage {ns}:main input
# 3
data modify storage {ns}:main input set value {{Slot:2b, count:0, plurial:""}}
execute store result storage {ns}:main input.count int 1 run scoreboard players get #vote_theme_3 {ns}.data
execute if score #vote_theme_3 {ns}.data matches 2.. run data modify storage {ns}:main input.plurial set value "s"
function {path}/preparation/display_themes_macro with storage {ns}:main input
# 4
data modify storage {ns}:main input set value {{Slot:3b, count:0, plurial:""}}
execute store result storage {ns}:main input.count int 1 run scoreboard players get #vote_theme_4 {ns}.data
execute if score #vote_theme_4 {ns}.data matches 2.. run data modify storage {ns}:main input.plurial set value "s"
function {path}/preparation/display_themes_macro with storage {ns}:main input
# 5
data modify storage {ns}:main input set value {{Slot:4b, count:0, plurial:""}}
execute store result storage {ns}:main input.count int 1 run scoreboard players get #vote_theme_5 {ns}.data
execute if score #vote_theme_5 {ns}.data matches 2.. run data modify storage {ns}:main input.plurial set value "s"
function {path}/preparation/display_themes_macro with storage {ns}:main input


# Change the correct paper to a book
execute if score @s {ns}.temp.theme_vote matches 1 run data modify block 0 5 0 Items[0].id set value "minecraft:book"
execute if score @s {ns}.temp.theme_vote matches 2 run data modify block 0 5 0 Items[1].id set value "minecraft:book"
execute if score @s {ns}.temp.theme_vote matches 3 run data modify block 0 5 0 Items[2].id set value "minecraft:book"
execute if score @s {ns}.temp.theme_vote matches 4 run data modify block 0 5 0 Items[3].id set value "minecraft:book"
execute if score @s {ns}.temp.theme_vote matches 5 run data modify block 0 5 0 Items[4].id set value "minecraft:book"

# Place the papers in the inventory
execute if data entity @s Inventory[5] run function {ns}:cosmetics/hats/clear_inventory
execute unless items entity @s inventory.11 * run item replace entity @s inventory.11 from block 0 5 0 container.0
execute unless items entity @s inventory.12 * run item replace entity @s inventory.12 from block 0 5 0 container.1
execute unless items entity @s inventory.13 * run item replace entity @s inventory.13 from block 0 5 0 container.2
execute unless items entity @s inventory.14 * run item replace entity @s inventory.14 from block 0 5 0 container.3
execute unless items entity @s inventory.15 * run item replace entity @s inventory.15 from block 0 5 0 container.4

# Remove blocks
setblock 0 5 0 air
""")

	# /preparation/display_themes_macro
	write_function(f"{path}/preparation/display_themes_macro", """
$data modify block 0 5 0 Items[$(Slot)].components."minecraft:lore" set value [[{"text":"$(count)","color":"aqua","italic":false},{"text":" vote$(plurial)","color":"gray"}]]
""")

	# /preparation/forceload_and_take_player
	write_function(f"{path}/preparation/forceload_and_take_player", f"""
# Forceload
forceload add ~ ~ ~48 ~48

# Take a random player, teleport him and apply ID
tag @r[scores={{{ns}.temp.id=-1}}] add {ns}.temp
tp @p[tag={ns}.temp] ~24 ~18.69 ~24 135 0
scoreboard players operation @p[tag={ns}.temp] {ns}.temp.id = @s {ns}.temp.id

# Remove temporary tag
tag @p[tag={ns}.temp] remove {ns}.temp
""")

	# /preparation/get_random_theme
	write_function(f"{path}/preparation/get_random_theme", f"""
$data modify storage {ns}:main input set value {{theme:$(theme), index:0}}
execute store result score #modulo_rand {ns}.data run data get storage {ns}:main build_battle_themes
function {ns}:utils/get_random/main
execute store result storage {ns}:main input.index int 1 run scoreboard players get #random {ns}.data
function {path}/preparation/get_theme with storage {ns}:main input
""")

	# /preparation/get_theme
	write_function(f"{path}/preparation/get_theme", f"""
$data modify storage {ns}:main themes.theme$(theme) set from storage {ns}:main build_battle_themes[$(index)]
$data remove storage {ns}:main build_battle_themes[$(index)]
""")

	# /preparation/main
	write_function(f"{path}/preparation/main", f"""
# Summon markers from 8 100 8, progressively add 48 to z until 8 100 248, then increment x
scoreboard players set #x {ns}.data 8
scoreboard players set #z {ns}.data 8
scoreboard players set #next_id {ns}.temp.id 0
execute as @a[tag=!detached] summon marker run function {path}/preparation/summon_marker

# Remove gravity for every player
execute as @a[tag=!detached] run attribute @s minecraft:gravity base set 0.0

## Choose themes
# Get the themes list in storage {ns}:main build_battle_themes
execute unless data storage {ns}:main build_battle_themes[5] run function {path}/preparation/themes_list

# Pick 5 random themes by getting random numbers between 0 and the number of themes
data modify storage {ns}:main themes set value {{theme1:{{}}, theme2:{{}}, theme3:{{}}, theme4:{{}}, theme5:{{}}}}

data modify storage {ns}:main theme_select set value {{theme:1}}
function {path}/preparation/get_random_theme with storage {ns}:main theme_select
data modify storage {ns}:main theme_select.theme set value 2
function {path}/preparation/get_random_theme with storage {ns}:main theme_select
data modify storage {ns}:main theme_select.theme set value 3
function {path}/preparation/get_random_theme with storage {ns}:main theme_select
data modify storage {ns}:main theme_select.theme set value 4
function {path}/preparation/get_random_theme with storage {ns}:main theme_select
data modify storage {ns}:main theme_select.theme set value 5
function {path}/preparation/get_random_theme with storage {ns}:main theme_select

# Display the themes in the inventory
execute as @a[tag=!detached] in {ns}:game run function {path}/preparation/display_themes
""")

	# /preparation/second
	write_function(f"{path}/preparation/second", f"""
# XP Bar
function {path}/xp_bar_preparation
execute as @a[tag=!detached] run function {ns}:cosmetics/hats/clear_inventory

# Start the building time when the voting time is over
execute if score #build_battle_seconds {ns}.data matches 0.. run function {path}/building_time/start
""")

	# /preparation/prepare_plot
	write_function(f"{path}/preparation/prepare_plot", f"""
execute positioned ~5 ~7 ~5 run fill ~ ~ ~ ~38 ~13 ~38 air
execute positioned ~5 ~7 ~5 run fill ~ ~14 ~ ~38 ~27 ~38 air
setblock ~3 ~7 ~3 grass_block
function {path}/building_time/change_ground
tag @s add {ns}.plot_ready

# Out of the ground, for a player who was falling while the plot loaded
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id
execute if score #build_battle_state {ns}.data matches 1 run tp @a[tag=!detached,predicate={ns}:has_same_temp_id] ~24 ~18.69 ~24
""")

	# /preparation/summon_marker
	write_function(f"{path}/preparation/summon_marker", f"""
# Get coordinates of marker
execute store result entity @s Pos[0] double 1 run scoreboard players get #x {ns}.data
data modify entity @s Pos[1] set value 95.0d
execute store result entity @s Pos[2] double 1 run scoreboard players get #z {ns}.data

# Get ID and add tag
scoreboard players operation @s {ns}.temp.id = #next_id {ns}.temp.id
tag @s add {ns}.build_battle_marker

# Forceload the zone, and take a player
execute at @s run function {path}/preparation/forceload_and_take_player

# Increment z and ID
scoreboard players add #z {ns}.data 48
scoreboard players add #next_id {ns}.temp.id 1

# Increment x if z >= 248
execute if score #z {ns}.data matches 248.. run scoreboard players add #x {ns}.data 48
execute if score #z {ns}.data matches 248.. run scoreboard players set #z {ns}.data 8
""")

	# /preparation/themes_list
	themes: str = "\n".join(
		f'data modify storage {ns}:main build_battle_themes append value {{"fr":"{french}","en":"{english}"}}' for french, english in THEMES.items()
	)
	write_function(f"{path}/preparation/themes_list", f"""
function {translations}/preparation/themes_list
data modify storage {ns}:main build_battle_themes set value []
{themes}
""")

