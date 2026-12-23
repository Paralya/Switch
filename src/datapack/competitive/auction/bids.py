""" The bids: each player holds three stacks of Topaz, and a right click adds one of them to the last bid.

A bid is taken from the group at once and given back when another group bids more, so nobody bids more than they have.
"""
# Imports
from beet import ItemModel, Model
from stewbeet import JsonDict, Mem, TextComponent, write_function

from ...utils.score import play
from ..definitions import HOLD_TICKS, PALACE_Z
from ..objects.common import group_name
from ..objects.definitions import OBJECTS
from ..signs import on_signs
from ..texts import ATTACHED, LANGS, QUIET, dumps, per_lang, refusal, value
from ..topaz import TOPAZ
from .definitions import BID_TICKS, CALLS, LATE_FALL, LATE_LEAST, LATE_TICKS, RAISES, STAND, START_BID
from .displays import LIT, moving, pose, shown, tags

# Constants
NOTE_TICKS: int = 30
""" How long a refusal stays above the hotbar. """

PRICE_SIZE: float = 2.1
EFFECT_SIZE: float = 1.25
CALL_SIZE: float = 1.6
""" Of the last bid, of what the object does, and of the words that take its place when nobody bids more. """
PULSE_TICKS: int = 3


# Functions
def write_bids() -> None:
	write_stack_model()
	write_open()
	write_tick()
	write_click()
	write_accept()
	write_show()
	write_hud()


def write_stack_model() -> None:
	""" Write the model of the stacks: the Topaz, held smaller so that it does not hide the arena. """
	ns: str = Mem.ctx.project_id
	held: JsonDict = {"rotation": [0, -90, 25], "translation": [1.13, 3.2, 1.13], "scale": [0.36, 0.36, 0.36]}
	assets = Mem.ctx.assets[ns]
	assets.models["item/bid"] = Model({"parent": f"{ns}:item/topaz", "display": {"firstperson_righthand": held}})
	assets.item_models["bid"] = ItemModel({"model": {"type": "minecraft:model", "model": f"{ns}:item/bid"}})


def write_open() -> None:
	""" Write auction/bids/open: the players come back to their own eyes, around the object, with what they bid in their hands. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	x, y, z = STAND

	def sign(part: str, height: float, scale: float, text: str) -> str:
		return f'summon text_display {x} {y + height} {z} {{{tags("sign", part)},billboard:"vertical",{LIT},background:0,shadow:true,line_width:2000,text:{text},{pose(scale)}}}'

	names: str = "\n".join(
		on_signs(
			f"execute if score #lot {ns}.competitive matches {rank} in {ns}:game run {sign('name', 2.16, 1.5, 'TEXT')}",
			**{lang: {"text": thing.name(lang), "color": thing.color, "bold": True} for lang in LANGS},
		)
		for rank, thing in enumerate(OBJECTS)
	)
	write_function(f"{path}/open", f"""
scoreboard players set #auction {ns}.competitive 2
scoreboard players set #bid {ns}.competitive {START_BID - 1}
scoreboard players set #bidder {ns}.competitive 0
scoreboard players set #bid_time {ns}.competitive {BID_TICKS}
scoreboard players set #late {ns}.competitive {LATE_TICKS}
scoreboard players set #pulse {ns}.competitive 0
scoreboard players set @a {ns}.competitive.hold 0
scoreboard players set @a {ns}.competitive.note 0

{names}
execute in {ns}:game run {sign("effect", 1.66, EFFECT_SIZE, '""')}
execute in {ns}:game run {sign("price", 1.02, PRICE_SIZE, '""')}
function {path}/show_effect
{chr(10).join(
	f'bossbar add {ns}:auction/{lang} ""{chr(10)}bossbar set {ns}:auction/{lang} max {BID_TICKS}{chr(10)}'
	f"bossbar set {ns}:auction/{lang} players @a[tag=!detached,scores={{{ns}.lang={score}}}]"
	for score, lang in enumerate(LANGS)
)}
{chr(10).join(f"execute if score #lot {ns}.competitive matches {rank} run bossbar set {ns}:auction/{lang} color {thing.bar}" for rank, thing in enumerate(OBJECTS) for lang in LANGS)}

function {ns}:competitive/auction/circle/gather
execute as {ATTACHED} run function {path}/give
function {path}/show
{play(ATTACHED, "item.goat_horn.sound.1", 0.6, 1.2)}
""")

	# The three stacks, told apart by their size
	words: dict[str, str] = {"fr": "Miser", "en": "Bid"}
	write_function(f"{path}/give", f"clear @s {bid_item()}\nexecute unless score @s {ns}.competitive.group matches 1.. run return 0\n" + "\n".join(
		f"execute if score @s {ns}.lang matches {score} run item replace entity @s hotbar.{3 + rank} with warped_fungus_on_a_stick["
		f'!max_damage,!damage,max_stack_size=64,item_model="{ns}:bid",item_name={dumps({"text": f"{words[lang]} +{raised}", "color": "#FFB347"})}] {raised}'
		for score, lang in enumerate(LANGS) for rank, raised in enumerate(RAISES)
	))


def bid_item(raised: int | None = None) -> str:
	""" Item predicate of the stacks a player bids with, or of the one that adds this much. """
	return "warped_fungus_on_a_stick" if raised is None else f"warped_fungus_on_a_stick[count={raised}]"


def write_tick() -> None:
	""" Write auction/bids/tick: the clicks first, then the clock and what it calls. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	time: str = f"#bid_time {ns}.competitive"
	write_function(f"{path}/tick", f"""
execute as @a[tag=!detached,sort=random,scores={{{ns}.right_click=1..}}] at @s run function {path}/click
execute if score #pulse {ns}.competitive matches 1.. run function {path}/calm

scoreboard players remove {time} 1
{chr(10).join(f"execute store result bossbar {ns}:auction/{lang} value run scoreboard players get {time}" for lang in LANGS)}
{chr(10).join(f"execute if score {time} matches {ticks} run function {ns}:competitive/auction/sale/call_{rank}" for rank, ticks in enumerate(CALLS))}
execute if score {time} matches ..0 run return run function {ns}:competitive/auction/sale/start

scoreboard players operation #bar {ns}.competitive = {time}
scoreboard players operation #bar {ns}.competitive %= #10 {ns}.data
execute if score #bar {ns}.competitive matches 0 as {ATTACHED} unless score @s {ns}.competitive.note matches 1.. run function {path}/hud

# A stack thrown away or put aside comes back
execute if score #bar {ns}.competitive matches 0 in {ns}:game run kill @e[type=item,x=-80,y=60,z={PALACE_Z - 40},dx=100,dy=100,dz=80]
execute if score #bar {ns}.competitive matches 5 as @a[tag=!detached,scores={{{ns}.competitive.group=1..}}] {" ".join(f"if items entity @s hotbar.* {bid_item(raised)}" for raised in RAISES)} run tag @s add {ns}.auction.ready
execute if score #bar {ns}.competitive matches 5 as @a[tag=!detached,tag=!{ns}.auction.ready] run function {path}/give
tag @a remove {ns}.auction.ready
""")


def write_click() -> None:
	""" Write auction/bids/click, then auction/bids/offer, which refuses a bid or accepts it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	hold: str = f"{ns}.competitive.hold"
	write_function(f"{path}/click", f"""
execute if score @s {hold} matches 1.. run return run scoreboard players set @s {hold} {HOLD_TICKS}
scoreboard players set @s {hold} {HOLD_TICKS}
scoreboard players set #raise {ns}.competitive 0
{chr(10).join(f"execute if items entity @s weapon.mainhand {bid_item(raised)} run scoreboard players set #raise {ns}.competitive {raised}" for raised in RAISES)}
execute if score #raise {ns}.competitive matches 1.. if score @s {ns}.competitive.group matches 1.. run function {path}/offer
""")
	write_function(f"{path}/offer", f"""
execute if score @s {ns}.competitive.group = #bidder {ns}.competitive run return run function {path}/refuse_leading
function {ns}:competitive/topaz/read
scoreboard players operation #offer {ns}.competitive = #bid {ns}.competitive
scoreboard players operation #offer {ns}.competitive += #raise {ns}.competitive
execute if score #topaz {ns}.competitive < #offer {ns}.competitive run return run function {path}/refuse_poor
function {path}/accept
""")
	refusals: dict[str, dict[str, list[TextComponent]]] = {
		"leading": {"fr": ["Votre groupe a déjà la meilleure offre"], "en": ["Your group already has the best bid"]},
		"poor": {
			"fr": ["Il faudrait ", value("#offer"), TOPAZ, ", votre groupe en possède ", value("#topaz"), TOPAZ],
			"en": ["That takes ", value("#offer"), TOPAZ, ", your group has ", value("#topaz"), TOPAZ],
		},
	}
	for name, texts in refusals.items():
		write_function(f"{path}/refuse_{name}", f"""
scoreboard players set @s {ns}.competitive.note {NOTE_TICKS}
{per_lang("title @s actionbar TEXT", **{lang: refusal(*text) for lang, text in texts.items()})}
playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 0.7 0.7
""")


def write_accept() -> None:
	""" Write auction/bids/accept, as the player whose group takes the lead, and auction/bids/refund, which pays the last bid back. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	store: str = f"storage {ns}:competitive"
	leader: str = f"{ns}.auction.leader"
	members: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/accept", f"""
# The group that led gets its Topaz back
execute if score #bidder {ns}.competitive matches 1.. run function {path}/pass

scoreboard players operation #bid {ns}.competitive = #offer {ns}.competitive
scoreboard players operation #bidder {ns}.competitive = @s {ns}.competitive.group
execute store result {store} temp.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/take with {store} temp
tag @s add {leader}
function {ns}:competitive/auction/gems/throw

# The others have some time left to answer, less and less
execute if score #bid_time {ns}.competitive < #late {ns}.competitive run scoreboard players operation #bid_time {ns}.competitive = #late {ns}.competitive
scoreboard players remove #late {ns}.competitive {LATE_FALL}
execute if score #late {ns}.competitive matches ..{LATE_LEAST - 1} run scoreboard players set #late {ns}.competitive {LATE_LEAST}

scoreboard players set @a {ns}.competitive.note 0
function {path}/show
execute as {ATTACHED} run function {path}/hud
execute if score #called {ns}.competitive matches 1 run function {path}/show_effect
{play(ATTACHED, "block.note_block.bell", 0.7, 1.2)}
{play(ATTACHED, "block.amethyst_block.chime", 0.9, 1.3)}
""")
	write_function(f"{path}/take", f"""
$scoreboard players operation #group_$(group) {ns}.competitive.topaz -= #bid {ns}.competitive
$data modify {store} auction.leader set from {store} groups.$(group)
""")

	# As anyone: #group is the group that led
	write_function(f"{path}/pass", f"""
function {path}/refund
tag @a remove {leader}
function {ns}:competitive/auction/gems/vanish
execute as {members} at @s run playsound minecraft:block.note_block.didgeridoo ambient @s ~ ~ ~ 0.9 1.4
""")
	write_function(f"{path}/refund", f"""
scoreboard players operation #group {ns}.competitive = #bidder {ns}.competitive
execute store result {store} temp.group int 1 run scoreboard players get #bidder {ns}.competitive
function {path}/refund_group with {store} temp
""")
	write_function(f"{path}/refund_group", f"$scoreboard players operation #group_$(group) {ns}.competitive.topaz += #bid {ns}.competitive")


def write_show() -> None:
	""" Write auction/bids/show, the last bid over the object and on the boss bars, whose glow takes the color of the group. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	price: str = shown("price", ",limit=1")
	start: dict[str, list[TextComponent]] = {
		"fr": ["Mise de départ : ", {"text": str(START_BID), "color": "yellow"}, TOPAZ], "en": ["Opening bid: ", {"text": str(START_BID), "color": "yellow"}, TOPAZ],
	}
	last: dict[str, list[TextComponent]] = {lang: [value("#bid"), TOPAZ, "  ", group_name("auction.leader", lang)] for lang in LANGS}

	def bars(texts: dict[str, list[TextComponent]]) -> str:
		return "\n".join(
			f"execute if score #lot {ns}.competitive matches {rank} run bossbar set {ns}:auction/{lang} name "
			+ dumps(["", {"text": thing.name(lang), "color": thing.color}, "   ", *texts[lang]])
			for rank, thing in enumerate(OBJECTS) for lang in LANGS
		)

	write_function(f"{path}/show", f"""
execute if score #bidder {ns}.competitive matches 0 run return run function {path}/show_start
{on_signs(f"data modify entity {price} text set value TEXT", **{lang: ["", *texts] for lang, texts in last.items()})}
data merge entity {price} {moving(1, pose(PRICE_SIZE * 1.4))}
scoreboard players set #pulse {ns}.competitive {PULSE_TICKS}
data modify entity {shown("prize", ",limit=1")} glow_color_override set from storage {ns}:competitive auction.leader.rgb
{bars(last)}
""")
	write_function(f"{path}/show_effect", f"""
scoreboard players set #called {ns}.competitive 0
{on_signs(f"data modify entity {shown('effect', ',limit=1')} text set from storage {ns}:competitive auction.object.effect_LANG")}
data merge entity {shown("effect", ",limit=1")} {moving(4, pose(EFFECT_SIZE))}
""")
	write_function(f"{path}/show_start", (
		on_signs(f"data modify entity {price} text set value TEXT", **{lang: ["", *texts] for lang, texts in start.items()}) + f"\n{bars(start)}"
	))
	write_function(f"{path}/calm", f"""
scoreboard players remove #pulse {ns}.competitive 1
execute if score #pulse {ns}.competitive matches 0 run data merge entity {price} {moving(5, pose(PRICE_SIZE))}
""")


def write_hud() -> None:
	""" Write auction/bids/hud, what a player reads above their hotbar: whether their group leads, and what it has left. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/bids"
	texts: dict[str, dict[str, JsonDict]] = {
		"leading": {
			"fr": {"text": "Votre groupe mène avec ", "color": "green", "extra": [value("#bid"), TOPAZ, "   Il lui reste ", value("#topaz"), TOPAZ]},
			"en": {"text": "Your group leads with ", "color": "green", "extra": [value("#bid"), TOPAZ, "   It has ", value("#topaz"), TOPAZ, " left"]},
		},
		"beaten": {
			"fr": {"text": "Votre groupe possède ", "color": QUIET, "extra": [value("#topaz"), TOPAZ, ", il ne peut plus suivre"]},
			"en": {"text": "Your group has ", "color": QUIET, "extra": [value("#topaz"), TOPAZ, ", it cannot follow"]},
		},
		"open": {
			"fr": {"text": "Clic droit pour miser", "color": "gold", "extra": [{"text": "   Votre groupe possède ", "color": "aqua"}, value("#topaz"), TOPAZ]},
			"en": {"text": "Right click to bid", "color": "gold", "extra": [{"text": "   Your group has ", "color": "aqua"}, value("#topaz"), TOPAZ]},
		},
	}
	for name, lines in texts.items():
		write_function(f"{path}/hud_{name}", per_lang("title @s actionbar TEXT", **lines))
	write_function(f"{path}/hud", f"""
execute unless score @s {ns}.competitive.group matches 1.. run return 0
function {ns}:competitive/topaz/read
execute if score @s {ns}.competitive.group = #bidder {ns}.competitive run return run function {path}/hud_leading
execute if score #topaz {ns}.competitive <= #bid {ns}.competitive run return run function {path}/hud_beaten
function {path}/hud_open
""")

