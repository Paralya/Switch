# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_function


# Classes
@dataclass(frozen=True)
class SuccesCategory:
	""" A category of the succes menu, whose pages are the trigger values 100 x code + page. """
	code: int
	storage: str
	""" Its list in storage switch:advancements categories, empty for the community tiers that community/menu appends. """
	name_fr: str
	name_en: str


SUCCES_CATEGORIES: tuple[SuccesCategory, ...] = (
	SuccesCategory(code=1, storage="minigames", name_fr="Mini-jeux", name_en="Minigames"),
	SuccesCategory(code=2, storage="lobby", name_fr="Lobby", name_en="Lobby"),
	SuccesCategory(code=3, storage="general", name_fr="Général", name_en="General"),
	SuccesCategory(code=4, storage="", name_fr="Communauté", name_en="Community"),
)


# Functions
def write_trigger_succes() -> None:
	""" Write the succes trigger, a view of 18 advancements per page with the player's state of each.

	The trigger value 1 opens the running minigame to its players and the lobby to everyone else, with links to the categories.
	Value 2 opens the same view on the player already shown, whose id the viewer's score succes_of holds.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player/trigger/succes"

	# /main (macro: player), called by the server's command /succes <player>
	write_function(f"{path}/main", f"""
$execute unless entity $(player) run return run tellraw @s {{"translate":"argument.entity.notfound.player","color":"red"}}
$scoreboard players operation @s {ns}.succes_of = $(player) {ns}.id
scoreboard players set @s {ns}.trigger.succes 2
function {path}/entry
""")

	write_function(f"{path}/entry", f"""
# The player whose advancements are shown, the viewer when that player left
execute if score @s {ns}.trigger.succes matches 1 run scoreboard players operation @s {ns}.succes_of = @s {ns}.id
scoreboard players operation #player_id {ns}.id = @s {ns}.succes_of
tag @a remove {ns}.succes_shown
tag @a[predicate={ns}:has_same_id] add {ns}.succes_shown
execute unless entity @a[tag={ns}.succes_shown] run tag @s add {ns}.succes_shown

scoreboard players operation #succes_view {ns}.data = @s {ns}.trigger.succes
scoreboard players set @s {ns}.trigger.succes 0
scoreboard players operation #succes_category {ns}.data = #succes_view {ns}.data
scoreboard players operation #succes_category {ns}.data /= #100 {ns}.data
scoreboard players operation #succes_page {ns}.data = #succes_view {ns}.data
scoreboard players operation #succes_page {ns}.data %= #100 {ns}.data

execute if score #succes_view {ns}.data matches ..99 run scoreboard players set #succes_page {ns}.data 1
execute if score #succes_view {ns}.data matches ..99 run scoreboard players set #succes_category {ns}.data 2
execute if score #succes_view {ns}.data matches ..99 if score #engine_state {ns}.data matches 3 if entity @s[tag=!detached] unless data storage {ns}:main {{current_game:""}} run scoreboard players set #succes_category {ns}.data 0

# Entries of the view, and how many the player has
data modify storage {ns}:temp succes set value {{entries:[]}}
data modify storage {ns}:temp ids set value []
scoreboard players set #succes_done {ns}.data 0
execute if score #succes_category {ns}.data matches 0 run function {path}/mode_ids with storage {ns}:main
""" + "\n".join(
		f"execute if score #succes_category {ns}.data matches {category.code} run data modify storage {ns}:temp ids set from storage {ns}:advancements categories.{category.storage}"
		for category in SUCCES_CATEGORIES if category.storage
	) + f"""
execute if data storage {ns}:temp ids[0] run function {path}/collect with storage {ns}:temp ids[0]
execute if score #succes_category {ns}.data matches 4 run function {ns}:community/menu

# Pages of 18 lines
execute store result score #succes_count {ns}.data if data storage {ns}:temp succes.entries[]
scoreboard players operation #succes_pages {ns}.data = #succes_count {ns}.data
scoreboard players add #succes_pages {ns}.data 17
scoreboard players operation #succes_pages {ns}.data /= #18 {ns}.data
execute if score #succes_pages {ns}.data matches 0 run scoreboard players set #succes_pages {ns}.data 1
execute if score #succes_page {ns}.data > #succes_pages {ns}.data run scoreboard players operation #succes_page {ns}.data = #succes_pages {ns}.data
execute if score #succes_page {ns}.data matches ..0 run scoreboard players set #succes_page {ns}.data 1

scoreboard players operation #succes_skip {ns}.data = #succes_page {ns}.data
scoreboard players remove #succes_skip {ns}.data 1
scoreboard players operation #succes_skip {ns}.data *= #18 {ns}.data
execute if score #succes_skip {ns}.data matches 1.. run function {path}/skip

function {ns}:player/translations/trigger_succes_header
scoreboard players set #succes_lines {ns}.data 18
execute if data storage {ns}:temp succes.entries[0] run function {path}/print

execute if score #succes_view {ns}.data matches ..99 run return run function {ns}:player/translations/trigger_succes_categories
scoreboard players operation #temp {ns}.data = #succes_category {ns}.data
scoreboard players operation #temp {ns}.data *= #100 {ns}.data
scoreboard players operation #temp {ns}.data += #succes_page {ns}.data
execute store result storage {ns}:temp succes.nav.prev int 1 run scoreboard players remove #temp {ns}.data 1
execute store result storage {ns}:temp succes.nav.next int 1 run scoreboard players add #temp {ns}.data 2
execute store result storage {ns}:temp succes.nav.page int 1 run scoreboard players get #succes_page {ns}.data
execute store result storage {ns}:temp succes.nav.pages int 1 run scoreboard players get #succes_pages {ns}.data
execute store result storage {ns}:temp succes.nav.prev_page int 1 run scoreboard players remove #succes_page {ns}.data 1
execute store result storage {ns}:temp succes.nav.next_page int 1 run scoreboard players add #succes_page {ns}.data 2
scoreboard players remove #succes_page {ns}.data 1
function {ns}:player/translations/trigger_succes_pages with storage {ns}:temp succes.nav
""")

	write_function(f"{path}/mode_ids", f"$data modify storage {ns}:temp ids set from storage {ns}:advancements by_mode.$(current_game)")

	# /collect (macro: id), the live entry carries the percentages
	write_function(f"{path}/collect", f"""
$data modify storage {ns}:temp succes.entries append from storage {ns}:advancements all[{{id:$(id)}}]
$execute if entity @a[tag={ns}.succes_shown,advancements={{{ns}:visible/$(id)=true}}] run scoreboard players add #succes_done {ns}.data 1
data remove storage {ns}:temp ids[0]
execute if data storage {ns}:temp ids[0] run function {path}/collect with storage {ns}:temp ids[0]
""")

	write_function(f"{path}/skip", f"""
data remove storage {ns}:temp succes.entries[0]
scoreboard players remove #succes_skip {ns}.data 1
execute if score #succes_skip {ns}.data matches 1.. if data storage {ns}:temp succes.entries[0] run function {path}/skip
""")

	# /print: a community entry holds its own text in each language, an advancement entry is laid out by the translations
	write_function(f"{path}/print", f"""
data modify storage {ns}:temp temp set from storage {ns}:temp succes.entries[0]
execute if data storage {ns}:temp temp.fr run tellraw @s[scores={{{ns}.lang=0}}] {{"nbt":"temp.fr","storage":"{ns}:temp","interpret":true}}
execute if data storage {ns}:temp temp.en run tellraw @s[scores={{{ns}.lang=1}}] {{"nbt":"temp.en","storage":"{ns}:temp","interpret":true}}
execute unless data storage {ns}:temp temp.fr run function {ns}:player/translations/trigger_succes_line with storage {ns}:temp temp

data remove storage {ns}:temp succes.entries[0]
scoreboard players remove #succes_lines {ns}.data 1
execute if score #succes_lines {ns}.data matches 1.. if data storage {ns}:temp succes.entries[0] run function {path}/print
""")

