""" The banners of the inventory, one per group, that the players click to choose theirs while the session forms.

Moving a banner in any way counts as a click on it: where it ends up tells which one, then it is put back.
What they say is the same for everyone and kept in storage {ns}:competitive banners, except on the player's own group and the one they asked to join.
"""
# Imports
from beet import BannerPattern, ItemModifier
from stewbeet import JsonDict, Mem, set_json_encoder, write_function

from .definitions import GROUPS, MAX_GROUPS, GroupBanner
from .texts import ATTACHED, HEAD, LANGS, LIGHT_RED, dumps, tell

# Constants
SLOTS: tuple[int, ...] = tuple(9 * row + column for row in range(3) for column in (0, 1, 2, 3, 5, 6, 7, 8))
""" Slot inventory.<n> of each group, on both sides of an empty column. """

STATUSES: dict[str, dict[str, JsonDict]] = {
	"free": {"fr": {"text": "Cliquez pour entrer", "color": "green"}, "en": {"text": "Click to join", "color": "green"}},
	"open": {"fr": {"text": "Cliquez pour demander à entrer", "color": "yellow"}, "en": {"text": "Click to ask to join", "color": "yellow"}},
	"full": {"fr": {"text": "Groupe complet", "color": LIGHT_RED}, "en": {"text": "Full group", "color": LIGHT_RED}},
	"mine": {"fr": {"text": "Votre groupe, cliquez pour le quitter", "color": "aqua"}, "en": {"text": "Your group, click to leave it", "color": "aqua"}},
	"asked": {"fr": {"text": "Demande envoyée, en attente", "color": "gold"}, "en": {"text": "Request sent, waiting", "color": "gold"}},
}
""" First line below the name of a banner. The item model draws a badge for the last three. """


# Functions
def write_banners() -> None:
	write_group_data()
	write_update()
	write_draw()
	write_clicks()


def write_group_data() -> None:
	""" Write the patterns of the project, and the names, color and item of each group in storage {ns}:competitive groups. """
	ns: str = Mem.ctx.project_id
	for pattern in sorted({group.pattern for group in GROUPS if group.pattern and ":" not in group.pattern}):
		Mem.ctx.data[ns][BannerPattern][pattern] = set_json_encoder(BannerPattern({"asset_id": f"{ns}:{pattern}", "translation_key": f"block.minecraft.banner.{ns}.{pattern}"}))

	groups: str = ",".join(
		f'"{number}":{{fr:"{group.fr}",en:"{group.en}",color:"{group.text}",rgb:{int(group.text[1:], 16)},{labels(group)},item:{flag(group)}}}'
		for number, group in enumerate(GROUPS, start=1)
	)
	write_function(f"{ns}:competitive/banners/load", f"data modify storage {ns}:competitive groups set value {{{groups}}}")


def flag(group: GroupBanner) -> str:
	""" SNBT of the banner of a group as the signs show it, one block high and without its pole. """
	components: str = f'"minecraft:banner_patterns":{patterns(group)},"minecraft:item_model":"{Mem.ctx.project_id}:competitive/flag/{group.color}"'
	return f'{{id:"minecraft:{group.color}_banner",count:1,components:{{{components}}}}}'


def labels(group: GroupBanner) -> str:
	""" SNBT of the name of a group as text in its color, for each language. """
	return ",".join(f"label_{lang}:{dumps({'text': group.name(lang), 'color': group.text, 'bold': True})}" for lang in LANGS)


def patterns(group: GroupBanner) -> str:
	""" SNBT, whose unquoted keys keep these dyes from src/recolor.py. """
	if not group.pattern:
		return "[]"
	name: str = group.pattern if ":" in group.pattern else f"{Mem.ctx.project_id}:{group.pattern}"
	return f'[{{pattern:"{name}",color:"{group.ink}"}}]'


def write_update() -> None:
	""" Write banners/update, which reads the members of every group, and banners/refresh, which also shows them to everyone. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/banners"
	store: str = f"storage {ns}:competitive"

	def status(name: str) -> str:
		lore: str = ",".join(f"{lang}:[{dumps(line(text))}]" for lang, text in STATUSES[name].items())
		return f'{{status:"{name}",{lore}}}'

	write_function(f"{path}/refresh", f"""
execute unless score #state {ns}.competitive matches 1 run return 0
function {path}/update
execute as {ATTACHED} run function {path}/draw
""")
	write_function(f"{path}/update", "\n".join(f"function {path}/read {{group:{group}}}" for group in range(1, MAX_GROUPS + 1)))
	write_function(f"{path}/read", f"""
data modify {store} temp.members set value []
$data modify {store} temp.members append from {store} members[{{group:$(group)}}]
execute store result score #members {ns}.competitive if data {store} temp.members[]

data modify {store} temp.banner set value {status("free")}
execute if score #members {ns}.competitive matches 1.. run data modify {store} temp.banner set value {status("open")}
execute if score #members {ns}.competitive >= #size {ns}.competitive run data modify {store} temp.banner set value {status("full")}
execute if data {store} temp.members[0] run function {path}/add_member with {store} temp.members[0]

# The size of the stack is the number of members
data modify {store} temp.banner.count set value 1
execute if score #members {ns}.competitive matches 1.. store result {store} temp.banner.count int 1 run scoreboard players get #members {ns}.competitive
{chr(10).join(
	f"$data modify {store} banners.{lang}.{key}_$(group) set from {store} temp.banner.{source}"
	for lang in LANGS for key, source in (("status", "status"), ("count", "count"), ("lore", lang))
)}
""")
	member: str = f'{{text:"",italic:false,color:"white",extra:[{HEAD},{{text:" $(name)"}}]}}'
	write_function(f"{path}/add_member", f"""
{chr(10).join(f"$data modify {store} temp.banner.{lang} append value {member}" for lang in LANGS)}
data remove {store} temp.members[0]
execute if data {store} temp.members[0] run function {path}/add_member with {store} temp.members[0]
""")


def write_draw() -> None:
	""" Write banners/draw, which shows the banners to the player running it, and banners/give, which first takes back the ones moved. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/banners"
	drawing: str = f"scoreboard players set #drawing {ns}.competitive"
	languages: str = "\n".join(
		f"execute if score @s {ns}.lang matches {score} run function {path}/draw_{lang} with storage {ns}:competitive banners.{lang}" for score, lang in enumerate(LANGS)
	)
	write_function(f"{path}/give", f"""
{drawing} 1
clear @s {banner_test()}
{drawing} 0
function {path}/draw
""")
	write_function(f"{path}/draw", f"""
execute unless score #size {ns}.competitive matches 2.. run return 0

# Each change of a slot fires inventory_changed at once, which is a click unless #drawing
{drawing} 1
{languages}
execute if score @s {ns}.competitive.group matches 1.. run function {path}/mark_mine
execute if score @s {ns}.competitive.ask matches 1.. run function {path}/mark_asked
{drawing} 0
""")

	for lang in LANGS:
		write_function(f"{path}/draw_{lang}", "\n".join(
			f"$item replace entity @s inventory.{slot} with minecraft:{group.color}_banner["
			f'item_model="{ns}:competitive/banner/{group.color}",custom_model_data={{strings:["$(status_{number})"]}},'
			f"custom_name={dumps({'text': group.name(lang), 'color': group.text, 'bold': True, 'italic': False})},lore=$(lore_{number}),"
			f'custom_data={{{ns}:{{banner:true,group:{number}}}}},tooltip_display={{split_lines:false,hidden_components:["minecraft:banner_patterns"]}},'
			f"banner_patterns={patterns(group)}] $(count_{number})"
			for number, (slot, group) in enumerate(zip(SLOTS, GROUPS, strict=True), start=1)
		))

	for status, objective in (("mine", "group"), ("asked", "ask")):
		write_function(f"{path}/mark_{status}", "\n".join(
			f'execute if score @s {ns}.competitive.{objective} matches {number} run return run function {path}/mark {{slot:{slot},status:"{status}"}}'
			for number, slot in enumerate(SLOTS, start=1)
		))
		for lang in LANGS:
			Mem.ctx.data[ns].item_modifiers[f"competitive/banner_{status}_{lang}"] = set_json_encoder(ItemModifier({"type": "minecraft:sequence", "functions": [
				{"type": "minecraft:set_components", "components": {"minecraft:custom_model_data": {"strings": [status]}}},
				{"type": "minecraft:set_lore", "lore": [line(STATUSES[status][lang])], "mode": "replace_section", "offset": 0, "size": 1},
			]}))
	write_function(f"{path}/mark", "\n".join(
		f"$execute if score @s {ns}.lang matches {score} run item modify entity @s inventory.$(slot) {ns}:competitive/banner_$(status)_{lang}" for score, lang in enumerate(LANGS)
	))


def write_clicks() -> None:
	""" Write what a click on a banner does. A player whose inventory changed is tagged by engine/signals/inventory_changed. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/banners"
	clicked: str = f"scoreboard players set @s {ns}.competitive.clicked"

	# Every click is read before one is answered, as an answer draws the banners of everyone
	write_function(f"{path}/tick", f"""
execute as @a[tag={ns}.competitive.moved] run function {path}/read_click
execute as @a[tag={ns}.competitive.moved] at @s run function {path}/answer
""")
	write_function(f"{path}/read_click", f"""
{clicked} 0
{chr(10).join(
	f'execute if score @s {ns}.competitive.clicked matches 0 if items entity @s {slot} {banner_test()} run function {path}/read_slot {{slot:"{slot}"}}'
	for slot in ("player.cursor", "hotbar.*", "weapon.offhand")
)}
""")
	write_function(f"{path}/read_slot", "\n".join(
		f"$execute if items entity @s $(slot) {banner_test(group)} run return run {clicked} {group}" for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/answer", f"""
tag @s remove {ns}.competitive.moved
execute as @e[type=item,distance=..8] if items entity @s contents {banner_test()} run kill @s
function {path}/give
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.clicked
execute if score #group {ns}.competitive matches 1.. run function {path}/click
""")

	write_function(f"{path}/click", f"""
execute if score @s {ns}.competitive.group = #group {ns}.competitive run return run function {path}/leave
function {ns}:competitive/group/count
execute if score #members {ns}.competitive matches 0 run return run function {path}/enter
execute if score #members {ns}.competitive >= #size {ns}.competitive run return run function {path}/deny
function {ns}:competitive/request/ask
""")
	write_function(f"{path}/leave", f"""
function {ns}:competitive/group/leave_by_choice
playsound block.wool.break ambient @s ~ ~ ~ 1 0.8
function {path}/refresh
""")
	write_function(f"{path}/enter", f"""
function {ns}:competitive/group/move
playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.6 1.2
function {path}/refresh
""")
	write_function(f"{path}/deny", "playsound block.note_block.bass ambient @s ~ ~ ~ 0.6 0.7")

	# The message every player of the forming session gets
	write_function(f"{path}/propose", f"""
execute unless score #size {ns}.competitive matches 2.. run return 0
{tell(
	"@s",
	["Choisissez votre groupe !\nOuvrez votre inventaire (", {"keybind": "key.inventory", "color": "yellow"}, ") et cliquez sur une bannière"],
	["Choose your group!\nOpen your inventory (", {"keybind": "key.inventory", "color": "yellow"}, ") and click a banner"],
)}
function {path}/draw
""")


def line(text: JsonDict) -> JsonDict:
	""" A line of lore, without the italics of the game. """
	return {**text, "italic": False}


def banner_test(group: int | None = None) -> str:
	""" Item predicate of the banner of a group, or of any of them. """
	return f"*[custom_data~{{{Mem.ctx.project_id}:{{{'banner:true' if group is None else f'group:{group}'}}}}}]"

