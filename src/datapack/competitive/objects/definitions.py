""" What a group can own and use during a vote: the five goods of the shop, and the five objects sold at the auctions. """
# Imports
from dataclasses import dataclass

from stewbeet import JsonDict, Mem

from ...shop.shared_memory import icon


# Classes
@dataclass(frozen=True, kw_only=True)
class Thing:
	""" Something a group keeps until one of its players uses it. """
	key: str
	""" The score {ns}.competitive.own_<key> of a group is how many of it the group has. """
	fr: str
	en: str
	rule_fr: str
	rule_en: str
	""" The whole rule, read before using it. """
	done_fr: str
	done_en: str
	""" What its player did, said after their name: TARGET is the game, the player or the group it was aimed at. """
	item: str
	""" An item of the project, or a vanilla one with its namespace. """
	color: str

	def name(self, lang: str) -> str:
		return {"fr": self.fr, "en": self.en}[lang]

	def rule(self, lang: str) -> str:
		return {"fr": self.rule_fr, "en": self.rule_en}[lang]

	def done(self, lang: str) -> str:
		return {"fr": self.done_fr, "en": self.done_en}[lang]

	@property
	def picture(self) -> JsonDict:
		""" Its icon in a line of text. """
		return icon(self.item)

	def snbt(self) -> str:
		return item_snbt(self.item)


@dataclass(frozen=True, kw_only=True)
class Good(Thing):
	""" Something the shop sells. """
	price: int
	""" When a session opens, which is also its lowest one. """
	bought_fr: str
	bought_en: str
	""" What its buyer buys, said after their name. """


@dataclass(frozen=True, kw_only=True)
class AuctionObject(Thing):
	effect_fr: str
	effect_en: str
	""" What it does, in one short line. """
	bar: str
	""" Color of the boss bar of its auction, among the few names the game knows. """
	glass: str
	""" Block of the shrine's windows. """
	shrine: tuple[int, int]
	""" Middle of the shrine, x and z from the middle of the map. """

	def effect(self, lang: str) -> str:
		return {"fr": self.effect_fr, "en": self.effect_en}[lang]

	@property
	def rgb(self) -> int:
		return int(self.color[1:], 16)


# Functions
def item_snbt(item: str) -> str:
	""" An item to show: one of the project, or a vanilla one with its namespace. """
	if ":" in item:
		return f'{{id:"{item}"}}'
	return f'{{id:"minecraft:paper",components:{{"minecraft:item_model":"{Mem.ctx.project_id}:{item}"}}}}'


# Constants
THEFT_POINTS: int = 10
HEX_POINTS: int = 2
""" Lost at each defeat of a cursed group. """
BLESSING_PERCENT: int = 150
EFFECT_GAMES: int = 3
""" How many games a curse and a blessing last. """

GOODS: tuple[Good, ...] = (
	Good(
		key="curse", fr="Vote négatif", en="Negative vote", bought_fr="un vote négatif", bought_en="a negative vote", price=12,
		rule_fr=(
			"Le vote du joueur de votre choix compte -1 au lieu de +1.\n"
			"Exemple : un jeu a 4 votes, la victime vote pour lui et il passe à 3.\n"
			"Personne ne le sait avant la révélation, pas même la victime."
		),
		rule_en=(
			"The vote of the player you choose counts -1 instead of +1.\n"
			"Example: a game has 4 votes, the victim votes for it and it falls to 3.\n"
			"Nobody knows before the votes are revealed, not even the victim."
		),
		done_fr="rend négatif le vote de TARGET", done_en="turns the vote of TARGET negative", item="minecraft:poisonous_potato", color="#FF4D5E",
	),
	Good(
		key="double", fr="Double vote", en="Double vote", bought_fr="un double vote", bought_en="a double vote", price=8,
		rule_fr="Le vote du joueur qui l'utilise compte 2 fois.\nLes autres membres de son groupe gardent un vote normal.",
		rule_en="The vote of the player who uses it counts twice.\nThe other members of the group keep a normal vote.",
		done_fr="double son vote", done_en="doubles their own vote", item="minecraft:paper", color="#8CF03C",
	),
	Good(
		key="triple", fr="Triple vote", en="Triple vote", bought_fr="un triple vote", bought_en="a triple vote", price=14,
		rule_fr="Le vote du joueur qui l'utilise compte 3 fois.\nLes autres membres de son groupe gardent un vote normal.",
		rule_en="The vote of the player who uses it counts 3 times.\nThe other members of the group keep a normal vote.",
		done_fr="triple son vote", done_en="triples their own vote", item="minecraft:paper", color="#8CF03C",
	),
	Good(
		key="boost", fr="Votes d'un jeu x2", en="Votes of a game x2", bought_fr="un x2 de votes", bought_en="a x2 of votes", price=23,
		rule_fr="Tous les votes du jeu de votre choix sont doublés.", rule_en="Every vote of the game you choose is doubled.",
		done_fr="double les votes de TARGET", done_en="doubles the votes of TARGET", item="minecraft:firework_rocket", color="#FF9A3C",
	),
	Good(
		key="halve", fr="Votes d'un jeu /2", en="Votes of a game /2", bought_fr="un /2 de votes", bought_en="a /2 of votes", price=23,
		rule_fr="Le total du jeu de votre choix est divisé par 2, arrondi en dessous.",
		rule_en="The total of the game you choose is divided by 2, rounded down.",
		done_fr="divise par 2 les votes de TARGET", done_en="halves the votes of TARGET", item="minecraft:shears", color="#B56BFF",
	),
)

OBJECTS: tuple[AuctionObject, ...] = (
	AuctionObject(
		key="immunity", fr="Collier d'immunité", en="Immunity necklace",
		effect_fr="Annule tous les votes d'un jeu", effect_en="Cancels every vote of a game",
		rule_fr="Tous les votes du jeu de votre choix sont annulés : il ne sera pas joué.\nLes autres groupes ne le découvrent qu'à la révélation.",
		rule_en="Every vote of the game you choose is cancelled: it will not be played.\nThe other groups only learn it when the votes are revealed.",
		done_fr="annule les votes de TARGET", done_en="cancels the votes of TARGET",
		item="immunity_necklace", color="#F4E3B8", bar="white", glass="white_stained_glass", shrine=(-33, 9),
	),
	AuctionObject(
		key="theft", fr="Vol", en="Theft",
		effect_fr=f"Prend {THEFT_POINTS} points à un autre groupe", effect_en=f"Takes {THEFT_POINTS} points from another group",
		rule_fr=f"Prend {THEFT_POINTS} points au groupe de votre choix et vous les donne.\nS'il en a moins, vous prenez tout ce qu'il a. Tout le monde est prévenu.",
		rule_en=f"Takes {THEFT_POINTS} points from the group you choose and gives them to you.\nIf it has fewer, you take all it has. Everyone is told.",
		done_fr="vole $(amount) $(unit) à TARGET", done_en="steals $(amount) $(unit) from TARGET",
		item="minecraft:green_bundle", color="#8CF03C", bar="green", glass="lime_stained_glass", shrine=(-37, 5),
	),
	AuctionObject(
		key="hex", fr="Malédiction", en="Curse",
		effect_fr=f"-{HEX_POINTS} points par défaite d'un groupe, {EFFECT_GAMES} parties", effect_en=f"-{HEX_POINTS} points per loss of a group, {EFFECT_GAMES} games",
		rule_fr=(
			f"Pendant {EFFECT_GAMES} parties, le groupe de votre choix perd {HEX_POINTS} points à chaque défaite.\n"
			"Elle se brise s'il gagne un jeu. Tout le monde est prévenu.\n"
			"Défaite : aucun membre dans le camp gagnant, ni dans la première moitié du classement."
		),
		rule_en=(
			f"For {EFFECT_GAMES} games, the group you choose loses {HEX_POINTS} points at each defeat.\n"
			"It breaks if the group wins a game. Everyone is told.\n"
			"Defeat: no member on the winning side, nor in the first half of the ranking."
		),
		done_fr="maudit TARGET", done_en="curses TARGET",
		item="minecraft:ominous_bottle", color="#B56BFF", bar="purple", glass="purple_stained_glass", shrine=(-38, 0),
	),
	AuctionObject(
		key="blessing", fr="Bénédiction", en="Blessing",
		effect_fr=f"Vos points x1.5 pendant {EFFECT_GAMES} parties", effect_en=f"Your points x1.5 for {EFFECT_GAMES} games",
		rule_fr=(
			f"Pendant {EFFECT_GAMES} parties, les points gagnés par votre groupe sont multipliés par 1.5.\n"
			"Elle s'éteint à la première défaite, dont les points ne sont pas multipliés.\n"
			"Défaite : aucun membre dans le camp gagnant, ni dans la première moitié du classement."
		),
		rule_en=(
			f"For {EFFECT_GAMES} games, the points your group earns are multiplied by 1.5.\n"
			"It ends at the first defeat, whose points are not multiplied.\n"
			"Defeat: no member on the winning side, nor in the first half of the ranking."
		),
		done_fr="bénit son groupe", done_en="blesses their own group",
		item="stardust_fragment", color="#FFE04A", bar="yellow", glass="yellow_stained_glass", shrine=(-37, -5),
	),
	AuctionObject(
		key="coup", fr="Coup d'État", en="Coup d'État",
		effect_fr="Battez le boss, choisissez le prochain jeu", effect_en="Beat the boss, choose the next game",
		rule_fr=(
			"Arrête le vote : le joueur qui lance le coup d'État affronte le boss seul.\n"
			"S'il gagne, le jeu de votre choix est joué, même s'il n'était pas proposé.\n"
			"S'il perd, l'objet est perdu et un nouveau vote commence."
		),
		rule_en=(
			"Stops the vote: the player who starts the coup d'état fights the boss alone.\n"
			"If they win, the game you chose is played, even if it was not offered.\n"
			"If they lose, the object is gone and a new vote starts."
		),
		done_fr="lance un coup d'État pour TARGET", done_en="starts a coup d'état for TARGET",
		item="minecraft:tnt", color="#FF4D5E", bar="red", glass="red_stained_glass", shrine=(-33, -9),
	),
)
""" In the order of their shrines, from the left of a player who enters the arena. """

THINGS: tuple[Thing, ...] = (*GOODS, *OBJECTS)
THING: dict[str, Thing] = {thing.key: thing for thing in THINGS}

OBJECT_SCORES: tuple[str, ...] = (*(f"own_{thing.key}" for thing in THINGS), "hexed", "blessed")
""" Scores {ns}.competitive.<name> of a group: what it holds, then the games its curse and its blessing still last. """

