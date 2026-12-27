""" Sentences of the ceremony, in its lower cinema bar, and those left in the chat for the players who were not there. """
# Imports
import json
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from ..modes.definitions import LANG_PRETEXT
from ..shop.shared_memory import icon
from .definitions import BONUS_PERCENT, SUBTITLE_DROP

# Constants
type Line = list[JsonDict | str]

NAMED_HEROES: int = 4
""" Heroes whose names fit side by side in the cinema bar. A larger group is only counted. """


# Classes
@dataclass(frozen=True)
class Speech:
	""" The words of one language, a name or a number coming before or after them. """
	renounces: str
	renounce: str
	upgrades: str
	nothing: str
	reaches: str
	new_prestiges: str
	forever: str
	more_forever: str
	players: str


SPEECHES: dict[str, Speech] = {
	"fr": Speech(
		renounces=" renonce à tout.", renounce=" renoncent à tout.", upgrades=" améliorations.", nothing="Il n'en restera rien.",
		reaches=" atteint le prestige ", new_prestiges="Nouveaux prestiges : ",
		forever=" % de saphirs, pour toujours.", more_forever=" % de saphirs en plus pour chacun, pour toujours.", players=" joueurs",
	),
	"en": Speech(
		renounces=" gives up everything.", renounce=" give up everything.", upgrades=" upgrades.", nothing="Nothing will remain.",
		reaches=" reaches prestige ", new_prestiges="New prestiges: ",
		forever="% Sapphires, forever.", more_forever="% more Sapphires for each of them, forever.", players=" players",
	),
}

MINUS: JsonDict = {"text": "-", "color": "red"}


# Functions
def write_subtitles() -> None:
	""" Write one function per sentence, saying it in every language. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/ceremony/subtitle"
	data: str = f"{ns}.data"

	name, badge, names, reached = (hero_text(part) for part in ("[0].name", "[0].badge", "[].name", "[].reached"))
	sapphire: JsonDict = {**icon("sapphire"), "ascent": 7 - SUBTITLE_DROP}
	for score, lang in enumerate(LANG_PRETEXT):
		speech: Speech = SPEECHES[lang]
		count: Line = [number("#crowned", data, "gold"), speech.players]
		reaches: Line = [name, speech.reaches, {**hero_text("[0].rank"), "interpret": False, "color": "gold"}]
		more: Line = ["+", {"text": str(BONUS_PERCENT), "color": "gold"}, speech.more_forever]
		wealth: Line = [MINUS, number("#wealth", data, "red"), sapphire, "   ", MINUS, number("#upgrades", data, "red"), speech.upgrades]

		# Each sentence said of a hero alone, of a few heroes, then of many
		sentences: dict[str, tuple[Line, Line, Line]] = {
			"renounces": ([name, speech.renounces], [names, speech.renounce], [*count, speech.renounce]),
			"wealth": (wealth, wealth, wealth),
			"nothing": ([speech.nothing], [speech.nothing], [speech.nothing]),
			"reaches": (reaches, [speech.new_prestiges, reached], [speech.new_prestiges, *count]),
			"bonus": (["+", number("#level_bonus", data, "gold"), speech.forever], more, more),
		}
		reader: str = f"scores={{{ns}.lang={score}}}"
		for sentence, versions in sentences.items():
			for heroes, content in zip(("1", f"2..{NAMED_HEROES}", f"{NAMED_HEROES + 1}.."), versions, strict=True):
				line: str = json.dumps([{"text": "", "font": f"{ns}:subtitle"}, *content], ensure_ascii=False)
				write_function(f"{path}/{sentence}", f"execute if score #crowned {data} matches {heroes} run title @a[tag={ns}.prestige.seated,{reader}] actionbar {line}")

		recap: str = json.dumps(["", {"text": "[Prestige] ", "color": "gold"}, badge, " ", *reaches], ensure_ascii=False)
		write_function(f"{path}/recap", f"tellraw @a[{reader}] {recap}")

	# One line per hero, each taken off the list once told
	write_function(f"{path}/recap", f"""
data remove storage {ns}:prestige ceremony.heroes[0]
execute if data storage {ns}:prestige ceremony.heroes[0] run function {path}/recap
""")


def hero_text(part: str) -> JsonDict:
	""" Text of what the ceremony remembers of its heroes, who may have left since. """
	return {"storage": f"{Mem.ctx.project_id}:prestige", "nbt": f"ceremony.heroes{part}", "interpret": True, "separator": ", "}


def number(holder: str, objective: str, color: str) -> JsonDict:
	return {"score": {"name": holder, "objective": objective}, "color": color}

