""" The moments of the `switch:game` sky, which the `switch:day` timeline writes into `sky_color` and `core/sky` reads back. """
# Imports
from collections.abc import Callable
from dataclasses import dataclass
from typing import Any


# Constants
@dataclass(frozen=True)
class SkyMoment:
	tick: int
	code: int
	""" Blue byte of `sky_color` at variant 0. Variant v is drawn v ticks later, with the code minus v. """
	fog: tuple[str, ...]
	""" Per variant, an ARGB `alpha_blend` over the biome fog, 85 percent toward the palette's horizon so far terrain melts into the sky. """
	clouds: str
	""" ARGB multiplier of the vanilla clouds: alpha 0 hides them behind the painted ones. """


SKY_SIGNATURE_RG: tuple[int, int] = (106, 156)
""" Red and green of `sky_color` at code 255, scaled with the code. No vanilla biome has this sky colour, so the lobby never matches. """

DAWN: SkyMoment = SkyMoment(0, 238, ("#d8f0c0b8", "#d8f4d6a0", "#d8b8e0d8"), "#00ffffff")
NOON: SkyMoment = SkyMoment(6000, 255, ("#d8b8dbfa", "#d8b3f2eb", "#d8fad6eb"), "#00ffffff")
DUSK: SkyMoment = SkyMoment(12000, 233, ("#e0e07040", "#e0d06a98", "#e0e0b070"), "#00ffffff")
NIGHT: SkyMoment = SkyMoment(18000, 28, ("#e60c0e14", "#e60c0e14", "#e60c0e14"), "#00191926")
PLAIN_NIGHT: SkyMoment = SkyMoment(18003, 0, ("#e60c0e14",), "#ff191926")
""" `time of switch:game set 18003` gives a black sky that `core/sky` leaves to vanilla: a night with stars and clouds but no aurora. """


# Functions
def sky_tracks() -> dict[str, dict[str, Any]]:
	""" The `switch:day` tracks that encode each moment and variant in `sky_color`, tint the fog toward its palette and hide the vanilla clouds. """
	def keyframes(value_of: Callable[[SkyMoment, int], str]) -> list[dict[str, Any]]:
		return [{"ticks": moment.tick + variant, "value": value_of(moment, variant)} for moment in (DAWN, NOON, DUSK, NIGHT, PLAIN_NIGHT) for variant in range(len(moment.fog))]

	return {
		"minecraft:visual/cloud_color": {"keyframes": keyframes(lambda moment, _: moment.clouds), "modifier": "multiply"},
		"minecraft:visual/fog_color": {"keyframes": keyframes(lambda moment, variant: moment.fog[variant]), "modifier": "alpha_blend"},
		"minecraft:visual/sky_color": {"keyframes": keyframes(sky_color)},
	}


def sky_color(moment: SkyMoment, variant: int = 0) -> str:
	""" The `sky_color` that makes `core/sky` draw this moment. """
	code: int = moment.code - variant
	red, green = (int(channel * code / 255 + 0.5) for channel in SKY_SIGNATURE_RG)
	return f"#{red:02x}{green:02x}{code:02x}"

