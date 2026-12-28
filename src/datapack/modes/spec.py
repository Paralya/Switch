""" Typed model of a minigame and of a vote group.

Pure data: no beet, no stewbeet, no Mem. Everything the vote message, the lore and the starting
pop-ups need is declared here, and definitions.py turns it into storage entries.
"""
# Imports
from dataclasses import dataclass
from typing import Literal

# Constants
UNLIMITED: None = None
""" Value of ModeSpec.max_players when a mode accepts any number of players. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Localized:
	""" One short text in both supported languages, split into displayed lines.

	Lines are stored without their trailing newline: the emitter adds it back.
	"""

	fr: tuple[str, ...]
	""" French lines, ex: ("Survivez en repoussant les creepers", "dans une arène fermée") """

	en: tuple[str, ...]
	""" English lines, ex: ("Survive by pushing away creepers", "in a closed arena") """


@dataclass(frozen=True, kw_only=True)
class RoleSpec:
	""" A role of a mode, shown on the personal card of the players who receive it. """

	id: str
	""" Name of its card function under switch:engine/role_card/<mode id>/, ex: "traitor" """

	name: Localized
	""" Its name on one line, ex: ("Traître",) """

	goal: Localized
	""" One short line telling how this role wins, ex: ("Éliminez tous les innocents",) """

	color: str
	""" Colour of its card, light enough to read on a dark band, ex: "#ff5555" """


@dataclass(frozen=True, kw_only=True)
class VariantSpec:
	""" One way to play a mode, chosen by a second vote and handed to the mode as storage switch:main current_variant. """

	id: str
	""" Value of current_variant, ex: "boat" """

	name_fr: str
	""" Name shown in the second vote, ex: "Bateau" """

	name_en: str | None = None
	""" English name when it differs from the French one, otherwise name_fr is used. """

	estimated_time: str
	""" Human readable duration of this variant, ex: "3-8 mins" """

	description: Localized
	""" Two lines pitching the variant, shown in the vote lore. """

	min_players: int | None = None
	""" Smallest player count that offers the variant, ex: 12, or None for the mode's. """

	max_players: int | None = None
	""" Largest player count that offers the variant, or None for the mode's. """

	def display_name(self, lang: str) -> str:
		""" The variant name in the given language, falling back to French.

		Args:
			lang: Language key, ex: "fr" or "en"
		Returns:
			str: The localized name
		"""
		return self.name_en if lang == "en" and self.name_en is not None else self.name_fr


@dataclass(frozen=True, kw_only=True)
class ModeSpec:
	""" Everything the engine needs to know about one minigame, outside of its logic.

	The id must match the folder name under src/datapack/modes/, which is what the build validates.
	"""

	id: str
	""" Folder name and storage id, ex: "tnt_run". Frozen forever: the stats objectives embed it. """

	name_fr: str
	""" Name shown in the vote message, ex: "TNT Run" """

	name_en: str | None = None
	""" English name when it differs from the French one, otherwise name_fr is used. """

	min_players: int
	""" Smallest player count that allows the mode to be voted. """

	max_players: int | None = UNLIMITED
	""" Largest player count, or UNLIMITED when the mode has no upper bound. """

	group: str | None = None
	""" Vote group this mode belongs to, or None when the mode is its own group. """

	estimated_time: str
	""" Human readable duration shown in the lore, ex: "1-4 mins" """

	inspiration: str
	""" Where the concept comes from, ex: "Grian (2013)" """

	suggested_by: str
	""" Who proposed the mode. """

	developed_by: str
	""" Who implemented the mode. """

	description: Localized
	""" Two or three lines pitching the mode, shown in the vote lore. """

	accent: str
	""" Colour of the mode's intro card, ex: "#e33b2e" """

	rules: Localized
	""" Up to three short lines of the intro card telling how to play, ex: ("Ne vous arrêtez jamais de courir",) """

	ends_by: Literal["elimination", "clock", "rounds"] = "elimination"
	""" What decides the end of a game, so what the lobby shows meanwhile: the players still alive, the time left or the current round. """

	ambiance: str | None = None
	""" Post effect every player of the game sees from the end of the intro card to the end of the game, a key of resource_pack/ambiance.py AMBIANCES. """

	roles: tuple[RoleSpec, ...] = ()
	""" Roles announced on a personal card, the mode calling each card function when it hands the role out. """

	variants: tuple[VariantSpec, ...] = ()
	""" Ways to play this mode, which share its stats, rating and history. With two or more, the mode is voted alone, then a second vote picks one of the variants open to the players present.
	The first one must suit any player count the mode accepts: it is also what a mode plays when it is started without a vote. """

	@property
	def vote_group(self) -> str:
		""" The group this mode is voted under, defaulting to its own id.

		Returns:
			str: The group id
		"""
		return self.group if self.group is not None else self.id

	def display_name(self, lang: str) -> str:
		""" The mode name in the given language, falling back to French.

		Args:
			lang: Language key, ex: "fr" or "en"
		Returns:
			str: The localized name
		"""
		return self.name_en if lang == "en" and self.name_en is not None else self.name_fr


@dataclass(frozen=True, kw_only=True)
class GroupSpec:
	""" A vote entry gathering several minigames, shown before the second vote picks one. """

	id: str
	""" Group id, referenced by ModeSpec.group, ex: "layers" """

	name_fr: str
	""" Name shown in the vote message, ex: "Layers" """

	name_en: str | None = None
	""" English name when it differs from the French one, otherwise name_fr is used. """

	estimated_time: str
	""" Human readable duration covering every mode of the group, ex: "4-10 mins" """

	description: Localized
	""" Two lines pitching what the group has in common. """

	def display_name(self, lang: str) -> str:
		""" The group name in the given language, falling back to French.

		Args:
			lang: Language key, ex: "fr" or "en"
		Returns:
			str: The localized name
		"""
		return self.name_en if lang == "en" and self.name_en is not None else self.name_fr

