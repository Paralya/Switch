""" Sentences of the ceremony, in its lower cinema bar, and the one left in the chat for those who were not there. """
# Imports
import json
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from ..modes.definitions import LANG_PRETEXT
from ..shop.shared_memory import icon
from .definitions import SUBTITLE_DROP

type Line = list[JsonDict | str]


# Classes
@dataclass(frozen=True)
class Speech:
	""" The words of one language, a name or a number coming before or after them. The second of two versions is said of several heroes. """
	both: str
	""" Between the names of two heroes. """
	renounce: tuple[str, str]
	upgrades: str
	restarts: str
	reach: tuple[str, str]
	forever: str


SPEECHES: dict[str, Speech] = {
	"fr": Speech(
		both=" et ", renounce=(" renonce à tout.", " renoncent à tout."), upgrades=" améliorations.", restarts="Tout repart de zéro.",
		reach=(" atteint le prestige ", " atteignent le prestige "), forever=" % de saphirs, pour toujours.",
	),
	"en": Speech(
		both=" and ", renounce=(" gives up everything.", " give up everything."), upgrades=" upgrades.", restarts="Everything starts over.",
		reach=(" reaches prestige ", " reach prestige "), forever="% Sapphires, forever.",
	),
}

MINUS: JsonDict = {"text": "-", "color": "red"}


# Functions
def write_subtitles() -> None:
	""" Write one function per sentence, saying it in every language. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/ceremony/subtitle"
	sapphire: JsonDict = {**icon("sapphire"), "ascent": 7 - SUBTITLE_DROP}
	for score, lang in enumerate(LANG_PRETEXT):
		speech: Speech = SPEECHES[lang]
		reader: str = f"scores={{{ns}.lang={score}}}"
		wealth: Line = [MINUS, number("#wealth", "red"), sapphire, "   ", MINUS, number("#upgrades", "red"), speech.upgrades]
		bonus: Line = ["+", number("#level_bonus", "gold"), speech.forever]

		for heroes, verb, between in (("1", 0, ""), ("2", 1, speech.both), ("3..", 1, ", ")):
			names: JsonDict = {"storage": f"{ns}:prestige", "nbt": "ceremony.heroes[].name", "interpret": True, "separator": between}
			reached: Line = [names, speech.reach[verb], number("#level", "gold")]
			sentences: dict[str, Line] = {
				"renounces": [names, speech.renounce[verb]],
				"wealth": wealth,
				"restarts": [speech.restarts],
				"reaches": reached,
				"bonus": bonus,
				"reaches_bonus": [*reached, "   ", *bonus],
			}
			counted: str = f"execute if score #heroes {ns}.data matches {heroes} run"
			for sentence, content in sentences.items():
				line: str = json.dumps([{"text": "", "font": f"{ns}:subtitle"}, *content], ensure_ascii=False)
				write_function(f"{path}/{sentence}", f"{counted} title @a[tag={ns}.prestige.seated,{reader}] actionbar {line}")

			badge: JsonDict = {"storage": f"{ns}:prestige", "nbt": "ceremony.badge", "interpret": True}
			recap: str = json.dumps(["", {"text": "[Prestige] ", "color": "gold"}, badge, " ", *reached], ensure_ascii=False)
			write_function(f"{path}/recap", f"{counted} tellraw @a[{reader}] {recap}")


def number(holder: str, color: str) -> JsonDict:
	return {"score": {"name": holder, "objective": f"{Mem.ctx.project_id}.data"}, "color": color}

