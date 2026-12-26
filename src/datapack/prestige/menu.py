""" The prestige page of the shop: progress, what is lost and won, then the button that asks for the ceremony or gives it up. """
# Imports
import json

from stewbeet import JsonDict, Mem, write_function

from ..shop.choices import clickable, tip
from ..shop.shared_memory import LANGUAGE_SCORES, PRESTIGE_TRIGGER, get_money
from .definitions import BONUS_PERCENT, LEVELS, PRESTIGE_COST

# Constants
BAR_LENGTH: int = 20

TEXTS: dict[str, dict[str, str]] = {
	"fr": {
		"open": "Voir ce qu'un prestige coûte et rapporte", "ready": " Prestige disponible : ", "spent": "Dépensés dans les boutiques : ",
		"lose_money": "Vous perdez : ", "lose_upgrades": " et toutes vos améliorations (", "win_badge": "Vous gagnez : ",
		"win_bonus": f" devant votre pseudo et +{BONUS_PERCENT} % de saphirs, pour toujours (", "missing": "Encore ", "missing_after": " à dépenser avant de pouvoir passer.",
		"ask": "[Tout sacrifier et passer au prestige]", "ask_hover": "La cérémonie a lieu à la fin de la partie, devant tout le monde",
		"pending": "Votre cérémonie aura lieu à la fin de cette partie. ", "cancel": "[Annuler]", "cancel_hover": "Garder vos saphirs et vos améliorations",
		"back": "[Retour]", "back_hover": "Revenir à la boutique", "canceled": "Prestige annulé, vous gardez tout.",
		"announce": " va tout sacrifier pour atteindre le prestige ", "announce_end": " à la fin de cette partie !",
		"last": " Prestige maximum atteint", "last_bonus": " % de saphirs, pour toujours", "last_upgrades": "Vos améliorations ne seront plus jamais effacées. ",
	},
	"en": {
		"open": "See what a prestige costs and gives", "ready": " Prestige available: ", "spent": "Spent in the shops: ",
		"lose_money": "You lose: ", "lose_upgrades": " and all your upgrades (", "win_badge": "You win: ",
		"win_bonus": f" before your name and +{BONUS_PERCENT}% Sapphires, forever (", "missing": "", "missing_after": " left to spend before you can go further.",
		"ask": "[Sacrifice everything and prestige]", "ask_hover": "The ceremony takes place at the end of the game, in front of everyone",
		"pending": "Your ceremony will take place at the end of this game. ", "cancel": "[Cancel]", "cancel_hover": "Keep your Sapphires and your upgrades",
		"back": "[Back]", "back_hover": "Back to the shop", "canceled": "Prestige canceled, you keep everything.",
		"announce": " is going to sacrifice everything to reach prestige ", "announce_end": " at the end of this game!",
		"last": " Highest prestige reached", "last_bonus": "% Sapphires, forever", "last_upgrades": "Your upgrades will never be wiped again. ",
	},
}


# Functions
def write_menu() -> None:
	""" Write the shop line, the page and its two buttons. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige"
	texts: str = f"{path}/translations"
	last: str = f"score @s {ns}.prestige matches {len(LEVELS)}.."
	ready: str = f"unless {last} if score @s {ns}.prestige.spent matches {PRESTIGE_COST}.."

	# /read (as a player: storage {ns}:prestige shown, for the badges and the bar of the texts)
	write_function(f"{path}/read", f"""
scoreboard players add @s {ns}.prestige 0
scoreboard players operation #rank {ns}.data = @s {ns}.prestige
execute store result storage {ns}:prestige shown.rank int 1 run scoreboard players get #rank {ns}.data
execute store result storage {ns}:prestige shown.next_rank int 1 run scoreboard players add #rank {ns}.data 1

scoreboard players operation #bonus {ns}.data = @s {ns}.prestige
scoreboard players operation #bonus {ns}.data *= #{BONUS_PERCENT} {ns}.data
scoreboard players operation #next_bonus {ns}.data = #bonus {ns}.data
scoreboard players add #next_bonus {ns}.data {BONUS_PERCENT}

scoreboard players set #missing {ns}.data {PRESTIGE_COST}
scoreboard players operation #missing {ns}.data -= @s {ns}.prestige.spent
scoreboard players operation #filled {ns}.data = @s {ns}.prestige.spent
scoreboard players operation #filled {ns}.data *= #{BAR_LENGTH} {ns}.data
scoreboard players operation #filled {ns}.data /= #{PRESTIGE_COST} {ns}.data
scoreboard players operation #filled {ns}.data > #0 {ns}.data
scoreboard players operation #filled {ns}.data < #{BAR_LENGTH} {ns}.data
execute store result storage {ns}:prestige shown.filled int 1 run scoreboard players get #filled {ns}.data
function {path}/read_macro with storage {ns}:prestige shown
""")
	write_function(f"{path}/read_macro", f"""
$data modify storage {ns}:prestige shown.badge set from storage {ns}:prestige badges[$(rank)]
$data modify storage {ns}:prestige shown.next_badge set from storage {ns}:prestige badges[$(next_rank)]
$data modify storage {ns}:prestige shown.bar set from storage {ns}:prestige bars[$(filled)]
""")

	# /menu (from the shop trigger)
	write_function(f"{path}/menu", f"""
execute if score @s {ns}.trigger.shop matches {PRESTIGE_TRIGGER + 1} unless entity @s[tag={ns}.prestige.pending] {ready} run return run function {path}/ask
execute if score @s {ns}.trigger.shop matches {PRESTIGE_TRIGGER + 2} if entity @s[tag={ns}.prestige.pending] run return run function {path}/cancel
playsound block.note_block.bell ambient @s
function {path}/read
execute if {last} run return run function {texts}/last
function {path}/take_stock
function {texts}/menu
""")
	write_function(f"{path}/ask", f"""
tag @s add {ns}.prestige.pending

# Without a game to wait for, the ceremony starts on the next tick and needs no announcement
execute if score #engine_state {ns}.data matches 0 run return 1
function {path}/read
function {texts}/ask
execute as @a[scores={{{ns}.lang=0..}}] at @s run playsound minecraft:block.beacon.power_select ambient @s ~ ~ ~ 0.7 0.6
function {path}/menu
""")
	write_function(f"{path}/cancel", f"""
tag @s remove {ns}.prestige.pending
function {texts}/cancel
playsound minecraft:block.beacon.deactivate ambient @s
""")

	write_function(f"{path}/shop_line", f"function {path}/read")
	for lang_id, (score, name, *_) in LANGUAGE_SCORES.items():
		write_texts(lang_id, f"scores={{{ns}.lang={score}}}", name)


def write_texts(lang_id: str, reads: str, lang_name: str) -> None:
	""" Write every text of the prestige in one language.

	Args:
		reads: Selector argument of the players reading this language.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige"
	last: str = f"score @s {ns}.prestige matches {len(LEVELS)}.."
	spent: str = f"score @s {ns}.prestige.spent matches {PRESTIGE_COST}.."
	pending: str = f"entity @s[tag={ns}.prestige.pending]"
	words: dict[str, str] = TEXTS[lang_id]
	money: JsonDict = get_money()[lang_id]

	def tell(function: str, condition: str, *line: str | JsonDict, target: str = "@s") -> None:
		execute: str = f"execute {condition} run " if condition else ""
		write_function(function, f"{execute}tellraw {target}[{reads}] {json.dumps(['', *line], ensure_ascii=False)}")

	title: list[JsonDict] = [text("[", "#B8860B"), text("Prestige", "gold"), text("]", "#B8860B"), text(" "), shown("badge")]
	progress: list[JsonDict] = [shown("bar"), text(" "), score("@s", f"{ns}.prestige.spent", "yellow"), text(f" / {PRESTIGE_COST}", "gray"), money]
	percents: list[JsonDict] = [score("#bonus", f"{ns}.data", "white"), text("% -> "), score("#next_bonus", f"{ns}.data", "green"), text("%")]

	# The line under the list of shops
	line: JsonDict = clickable("➤ ", "#B8860B", PRESTIGE_TRIGGER, tip(words["open"]))
	write_function(f"{path}/shop_line", f"\n# {lang_name}")
	tell(f"{path}/shop_line", f"if {last}", {**line, "extra": [*title, text(words["last"], "gold")]}, "\n")
	tell(f"{path}/shop_line", f"unless {last} unless {spent}", {**line, "extra": [*title, text(" "), *progress]}, "\n")
	tell(f"{path}/shop_line", f"unless {last} if {spent}", {**line, "extra": [*title, text(words["ready"], "green"), shown("next_badge")]}, "\n")

	# The page
	menu: str = f"{path}/translations/menu"
	write_function(menu, f"\n# {lang_name}")
	tell(menu, "", "\n", *title)
	tell(menu, "", text(words["spent"], "gray"), *progress)
	tell(menu, "", text("- ", "red"), text(words["lose_money"], "gray"), score("@s", f"{ns}.money", "red"), money, text(words["lose_upgrades"], "gray"), score("#owned", f"{ns}.data", "red"), text(")", "gray"))
	tell(menu, "", text("+ ", "green"), text(words["win_badge"], "gray"), shown("next_badge"), {**text(words["win_bonus"], "gray"), "extra": percents}, text(")", "gray"))
	back: JsonDict = clickable(words["back"], "gold", 1, tip(words["back_hover"]))
	tell(menu, f"unless {spent}", text(words["missing"], "gray"), score("#missing", f"{ns}.data", "yellow"), money, text(words["missing_after"], "gray"), "\n", back)
	tell(menu, f"if {spent} unless {pending}", clickable(words["ask"], "green", PRESTIGE_TRIGGER + 1, tip(words["ask_hover"])), " ", back)
	tell(menu, f"if {pending}", text(words["pending"], "yellow"), clickable(words["cancel"], "red", PRESTIGE_TRIGGER + 2, tip(words["cancel_hover"])), " ", back)

	# The page of the last level
	write_function(f"{path}/translations/last", f"\n# {lang_name}")
	tell(f"{path}/translations/last", "", "\n", *title, text(words["last"], "gold"))
	tell(f"{path}/translations/last", "", text("+", "green"), score("#bonus", f"{ns}.data", "green"), text(words["last_bonus"]))
	tell(f"{path}/translations/last", "", text(words["last_upgrades"]), back)

	# The two answers
	write_function(f"{path}/translations/cancel", f"\n# {lang_name}")
	tell(f"{path}/translations/cancel", "", text(words["canceled"], "yellow"))
	write_function(f"{path}/translations/ask", f"\n# {lang_name}")
	tell(f"{path}/translations/ask", "", "\n", *title[:3], " ", {"selector": "@s", "color": "gold"}, text(words["announce"], "yellow"), shown("next_badge"), text(words["announce_end"], "yellow"), "\n", target="@a")


def text(content: str, color: str = "gray") -> JsonDict:
	return {"text": content, "color": color}


def score(holder: str, objective: str, color: str) -> JsonDict:
	return {"score": {"name": holder, "objective": objective}, "color": color}


def shown(field: str) -> JsonDict:
	""" A component that `prestige/read` left in the storage. """
	return {"nbt": f"shown.{field}", "storage": f"{Mem.ctx.project_id}:prestige", "interpret": True}


def progress_bars() -> list[JsonDict]:
	""" The progress bar at each number of filled segments.

	>>> progress_bars()[3]["extra"][0]["text"]
	'|||||||||||||||||'
	"""
	return [{"text": "|" * filled, "color": "#4a7bff", "bold": True, "extra": [{"text": "|" * (BAR_LENGTH - filled), "color": "dark_gray"}]} for filled in range(BAR_LENGTH + 1)]

