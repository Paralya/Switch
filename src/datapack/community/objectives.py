""" The goals the whole server fills together, and the tiers that reward every player registered before they fall. """
# Imports
from dataclasses import dataclass

# Constants
REWARDS: tuple[int, ...] = (50, 75, 100, 150, 200, 250, 350, 500, 750)
""" Sapphires of each tier rank of an objective, the tiers past the last value paying it too: more would fill the next tier of Sapphires spent by itself. """

TIER_COLORS: tuple[str, ...] = (
	"#AAAAAA", "#CD7F32", "#D8D8D8", "#FFD700", "#55FF55", "#55FFFF", "#5577FF", "#C060FF", "#FF5555", "#FF9900",
	"#FF77CC", "#B8FF3D", "#33E6C0", "#8FD3FF", "#FFFFFF",
)
""" Color of an objective after N tiers reached (gray, bronze, silver, gold, then gems), on the panel star and the tab titles. """

ANNOUNCE_DELAY_TICKS: int = 600
""" Game ticks into the next game before the tiers reached since the previous one are announced. """


# Classes
@dataclass(frozen=True)
class Tier:
	""" One threshold of an objective, the advancement `community/<id>` its players receive. """
	objective: Objective
	rank: int
	""" 1 for the objective's first tier. """
	value: int

	@property
	def id(self) -> str:
		return f"{self.objective.id}_{self.rank}"

	@property
	def reward(self) -> int:
		return REWARDS[min(self.rank, len(REWARDS)) - 1]

	@property
	def color(self) -> str:
		return TIER_COLORS[self.rank]

	@property
	def warning(self) -> int:
		""" Counter value from which the boss bar shows the tier, 95 % of it rounded up. """
		return -(-self.value * 95 // 100)

	@property
	def reached_fr(self) -> str:
		template: str = self.objective.reached_one_fr if self.value == 1 and self.objective.reached_one_fr else self.objective.reached_fr
		return template.format(n=format_number(self.value))

	@property
	def reached_en(self) -> str:
		template: str = self.objective.reached_one_en if self.value == 1 and self.objective.reached_one_en else self.objective.reached_en
		return template.format(n=format_number(self.value))


@dataclass(frozen=True)
class Objective:
	""" A server counter, `#<id> switch.community`, and the values at which it rewards the community. """
	id: str
	label_fr: str
	label_en: str
	reached_fr: str
	""" End of "La communauté ... !", with {n} the formatted tier value. """
	reached_en: str
	thresholds: tuple[int, ...]
	parent: str
	""" Where its first tier hangs in the tab: a branch of `community/tiers.BRANCHES`, or a tier of another objective. """
	icons: tuple[str, ...]
	""" The item of each tier, a vanilla id without its namespace. """
	reached_one_fr: str = ""
	""" Singular form of reached_fr for a tier of 1, when the plural one reads wrong. """
	reached_one_en: str = ""

	@property
	def tiers(self) -> tuple[Tier, ...]:
		return tuple(Tier(objective=self, rank=rank, value=value) for rank, value in enumerate(self.thresholds, start=1))


OBJECTIVES: tuple[Objective, ...] = (
	Objective(
		id="games", label_fr="Parties jouées", label_en="Games played",
		reached_fr="a joué {n} parties", reached_en="played {n} games",
		thresholds=(50, 100, 250, 500, 1000, 2500, 5000, 10000),
		parent="play",
		icons=("paper", "map", "filled_map", "compass", "recovery_compass", "cartography_table", "lodestone", "nether_star"),
	),
	Objective(
		id="kills", label_fr="Kills", label_en="Kills",
		reached_fr="a atteint {n} kills", reached_en="reached {n} kills",
		thresholds=(250, 500, 1000, 2500, 5000, 10000, 25000, 50000, 100000),
		parent="fight",
		icons=("wooden_sword", "stone_sword", "copper_sword", "iron_sword", "golden_sword", "diamond_sword", "netherite_sword", "trident", "mace"),
	),
	Objective(
		id="deaths", label_fr="Morts", label_en="Deaths",
		reached_fr="a atteint {n} morts", reached_en="reached {n} deaths",
		thresholds=(500, 1000, 2500, 5000, 10000, 25000, 50000, 100000),
		parent="kills_1",
		icons=("bone", "skeleton_skull", "zombie_head", "creeper_head", "piglin_head", "wither_skeleton_skull", "wither_rose", "dragon_head"),
	),
	Objective(
		id="wins", label_fr="Victoires", label_en="Victories",
		reached_fr="a remporté {n} victoires", reached_en="won {n} games",
		thresholds=(100, 250, 500, 1000, 2500, 5000, 10000, 25000),
		parent="win",
		icons=("copper_ingot", "iron_ingot", "gold_ingot", "emerald", "gold_block", "emerald_block", "netherite_ingot", "netherite_block"),
	),
	Objective(
		id="hours", label_fr="Heures de jeu", label_en="Hours played",
		reached_fr="a cumulé {n} heures de jeu", reached_en="played {n} hours together",
		thresholds=(24, 100, 250, 500, 1000, 2500, 5000, 10000),
		parent="play",
		icons=("torch", "lantern", "soul_lantern", "clock", "daylight_detector", "sea_lantern", "glowstone", "end_crystal"),
	),
	Objective(
		id="advancements", label_fr="Succès débloqués", label_en="Advancements",
		reached_fr="a débloqué {n} succès", reached_en="unlocked {n} advancements",
		thresholds=(50, 100, 250, 500, 1000, 2500, 5000, 10000),
		parent="achieve",
		icons=("book", "writable_book", "written_book", "enchanted_book", "bookshelf", "lectern", "enchanting_table", "knowledge_book"),
	),
	Objective(
		id="ratings", label_fr="Notes données", label_en="Ratings given",
		reached_fr="a donné {n} notes aux mini-jeux", reached_en="rated minigames {n} times",
		thresholds=(25, 50, 100, 250, 500, 1000, 2500, 5000),
		parent="players_2",
		icons=("feather", "ink_sac", "glow_ink_sac", "name_tag", "flower_banner_pattern", "goat_horn", "bell", "jukebox"),
	),
	Objective(
		id="players", label_fr="Joueurs inscrits", label_en="Players",
		reached_fr="compte {n} joueurs inscrits", reached_en="counts {n} registered players",
		thresholds=(10, 25, 50, 100, 250, 350, 500, 1000),
		parent="gather",
		icons=("leather_helmet", "copper_helmet", "chainmail_helmet", "iron_helmet", "golden_helmet", "diamond_helmet", "netherite_helmet", "player_head"),
	),
	Objective(
		id="online_record", label_fr="Record de connectés", label_en="Online record",
		reached_fr="a réuni {n} joueurs connectés en même temps", reached_en="gathered {n} players online at once",
		thresholds=(5, 10, 15, 20, 30, 40, 50, 75, 100),
		parent="players_1",
		icons=("music_disc_13", "music_disc_cat", "music_disc_blocks", "music_disc_chirp", "music_disc_far", "music_disc_mall", "music_disc_mellohi", "music_disc_stal", "music_disc_pigstep"),
	),
	Objective(
		id="winners", label_fr="Gagnants différents", label_en="Different winners",
		reached_fr="compte {n} gagnants différents", reached_en="counts {n} different winners",
		thresholds=(5, 10, 25, 50, 100, 150, 250, 500),
		parent="wins_1",
		icons=("rabbit_foot", "golden_carrot", "golden_apple", "cake", "totem_of_undying", "heart_of_the_sea", "enchanted_golden_apple", "dragon_egg"),
	),
	Objective(
		id="jumpers", label_fr="Joueurs à 5 jumps", label_en="5-jump players",
		reached_fr="compte {n} joueurs ayant fini 5 jumps", reached_en="counts {n} players who finished 5 jumps",
		reached_one_fr="compte un premier joueur ayant fini 5 jumps", reached_one_en="counts a first player who finished 5 jumps",
		thresholds=(1, 3, 5, 10, 15, 25, 40, 60, 100),
		parent="advancements_1",
		icons=("slime_ball", "slime_block", "leather_boots", "chainmail_boots", "iron_boots", "golden_boots", "diamond_boots", "netherite_boots", "elytra"),
	),
	Objective(
		id="world_tour", label_fr="Chaque mini-jeu joué", label_en="Each game played",
		reached_fr="a joué chaque mini-jeu {n} fois", reached_en="played every minigame {n} times",
		reached_one_fr="a joué chaque mini-jeu au moins une fois", reached_one_en="played every minigame at least once",
		thresholds=(1, 3, 5, 10, 25, 50),
		parent="games_2",
		icons=("oak_boat", "minecart", "saddle", "ender_pearl", "ender_eye", "end_portal_frame"),
	),
	Objective(
		id="sapphires_spent", label_fr="Saphirs dépensés", label_en="Sapphires spent",
		reached_fr="a dépensé {n} Saphirs", reached_en="spent {n} Sapphires",
		thresholds=(500, 1000, 2500, 5000, 10000, 25000, 50000, 100000, 200000, 300000, 400000, 500000, 750000, 1000000),
		parent="achieve",
		icons=(
			"lapis_lazuli", "prismarine_shard", "prismarine_crystals", "amethyst_shard", "lapis_block", "amethyst_block", "diamond", "diamond_block",
			"echo_shard", "trial_key", "ominous_trial_key", "vault", "ender_chest", "conduit",
		),
	),
)

TIERS: tuple[Tier, ...] = tuple(tier for objective in OBJECTIVES for tier in objective.tiers)


# Functions
def format_number(value: int) -> str:
	""" Digits grouped by thousands with a space, as the panel and the chat show them.

	>>> format_number(100000)
	'100 000'
	>>> format_number(950)
	'950'
	"""
	return f"{value:,}".replace(",", " ")

