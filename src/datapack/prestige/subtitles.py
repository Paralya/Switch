""" Sentences of the ceremony, in its lower cinema bar, and the one left in the chat for those who were not there. """
# Imports
import json
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from ..modes.definitions import LANG_PRETEXT
from ..shop.shared_memory import icon
from .definitions import SUBTITLE_DROP


# Classes
@dataclass(frozen=True)
class Speech:
	""" The words of one language, a name or a number coming before or after them. """
	renounces: str
	upgrades: str
	nothing: str
	reaches: str
	forever: str


SPEECHES: dict[str, Speech] = {
	"fr": Speech(
		renounces=" renonce à tout.", upgrades=" améliorations.", nothing="Il n'en restera rien.",
		reaches=" atteint le prestige ", forever=" % de saphirs, pour toujours.",
	),
	"en": Speech(
		renounces=" gives up everything.", upgrades=" upgrades.", nothing="Nothing will remain.",
		reaches=" reaches prestige ", forever="% Sapphires, forever.",
	),
}

MINUS: JsonDict = {"text": "-", "color": "red"}


# Functions
def write_subtitles() -> None:
	""" Write one function per sentence, saying it in every language. """
	ns: str = Mem.ctx.project_id
	hero: str = f"@a[tag={ns}.prestige.hero,limit=1]"

	# A hero may leave after the impact, which leaves nobody to select
	name, badge = ({"storage": f"{ns}:prestige", "nbt": f"ceremony.{part}", "interpret": True} for part in ("name", "badge"))
	sapphire: JsonDict = {**icon("sapphire"), "ascent": 7 - SUBTITLE_DROP}
	for score, lang in enumerate(LANG_PRETEXT):
		speech: Speech = SPEECHES[lang]
		reached: list[JsonDict | str] = [name, speech.reaches, number("#level", f"{ns}.data", "gold")]
		wealth: list[JsonDict | str] = [
			MINUS, number(hero, f"{ns}.money", "red"), sapphire, "   ", MINUS, number("#owned", f"{ns}.data", "red"), speech.upgrades,
		]
		sentences: dict[str, list[JsonDict | str]] = {
			"renounces": [name, speech.renounces],
			"wealth": wealth,
			"nothing": [speech.nothing],
			"reaches": reached,
			"bonus": ["+", number("#level_bonus", f"{ns}.data", "gold"), speech.forever],
		}
		reader: str = f"scores={{{ns}.lang={score}}}"
		for sentence, content in sentences.items():
			line: str = json.dumps([{"text": "", "font": f"{ns}:subtitle"}, *content], ensure_ascii=False)
			write_function(f"{ns}:prestige/ceremony/subtitle/{sentence}", f"title @a[tag={ns}.prestige.seated,{reader}] actionbar {line}")

		recap: str = json.dumps(["", {"text": "[Prestige] ", "color": "gold"}, badge, " ", *reached], ensure_ascii=False)
		write_function(f"{ns}:prestige/ceremony/subtitle/recap", f"tellraw @a[{reader}] {recap}")


def number(holder: str, objective: str, color: str) -> JsonDict:
	return {"score": {"name": holder, "objective": objective}, "color": color}

