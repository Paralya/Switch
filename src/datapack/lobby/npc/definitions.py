""" Who stands in the lobby, and what they say: a page of a dialogue leads to the next one, or to the one of the choice of the player.

A new character is a skin in assets/textures/npc and an Npc of NPCS.
"""
# Imports
from dataclasses import dataclass

type Words = tuple[tuple[str, str], ...]
""" Texts next to each other, each with its colour. """


# Classes
@dataclass(frozen=True)
class Choice:
	""" Something the player can say. """
	texts: tuple[str, str]
	""" In French, then in English. """
	leads_to: str


@dataclass(frozen=True)
class Page:
	name: str
	texts: tuple[Words, Words]
	""" In French, then in English. It is wrapped to the box, which holds three rows, one less for each choice. """
	leads_to: str | None = None
	""" Page after this one, None at the end of the dialogue or when the player chooses. """
	choices: tuple[Choice, ...] = ()


@dataclass(frozen=True)
class Npc:
	name: str
	position: str
	yaw: float
	pose: str
	""" SNBT of the limbs, the head being turned to the players. """
	color: int
	""" Of the leather armor. """
	held: str
	""" SNBT of the items in hand, by slot. """
	blink: dict[tuple[int, int], str]
	mouth: dict[tuple[int, int], str]
	""" Pixels of the face, out of 8 x 8, that change when the eyes are closed or the mouth is open. """
	pages: tuple[Page, ...]
	""" The dialogue opens on the first one. """
	tinted: bool = False
	""" Whether the dialogue box takes the colour of the armor. """

	@property
	def key(self) -> str:
		return self.name.lower()


# Constants
WHITE: str = "white"
GRAY: str = "gray"
GOLD: str = "gold"

NPCS: tuple[Npc, ...] = (
	Npc(
		name="OfChara",
		position="-22 69.8 3",
		yaw=90.0,
		pose="LeftLeg:[314f,8f,0f],RightLeg:[311f,4f,0f],LeftArm:[269f,60f,0f],RightArm:[344f,27f,25f]",
		color=3145472,
		held='mainhand:{id:"amethyst_block",count:1}',
		blink={
			(1, 5): "#EFC8B2", (2, 5): "#EFC8B2", (5, 5): "#EFC8B2", (6, 5): "#EFC8B2",
			(1, 6): "#D09A84", (2, 6): "#D09A84", (5, 6): "#D09A84", (6, 6): "#D09A84",
		},
		mouth={(3, 7): "#8A3030", (4, 7): "#8A3030"},
		pages=(
			Page(
				name="thinking",
				texts=((("Hmm...", WHITE),), (("Hmm...", WHITE),)),
				choices=(Choice(texts=("Tu fais quoi assis comme ça ?", "What are you doing down there?"), leads_to="which_kit"),),
			),
			Page(
				name="which_kit",
				texts=(
					(("Je suis en train de réfléchir à ", WHITE), ("quel kit", GOLD), (" choisir pour démonter les gens en face en ", WHITE), ("SheepWars", GOLD)),
					(("I'm trying to decide ", WHITE), ("which kit", GOLD), (" to pick to crush the other team in ", WHITE), ("SheepWars", GOLD)),
				),
				leads_to="question",
			),
			Page(
				name="question",
				texts=((("Molette, puis clic droit", GRAY),), (("Scroll, then right-click", GRAY),)),
				choices=(
					Choice(texts=("Ah, et tu conseilles quoi du coup ?", "Oh, so what do you recommend?"), leads_to="favorite"),
					Choice(texts=("C'est quoi le pire selon toi ?", "Which one is the worst?"), leads_to="worst"),
				),
			),
			Page(
				name="favorite",
				texts=(
					(("Mon kit préféré, c'est ", WHITE), ("Plus de Vie", GOLD), (" : il donne jusqu'à 2,5 coeurs de plus !", WHITE)),
					(("My favorite kit is ", WHITE), ("More Health", GOLD), (": it gives up to 2.5 extra hearts!", WHITE)),
				),
				leads_to="shop",
			),
			Page(
				name="worst",
				texts=(
					(("Pour moi, le pire kit, c'est ", WHITE), ("Mobilité", GOLD), (" !", WHITE)),
					(("If you ask me, the worst kit is ", WHITE), ("Mobility", GOLD), ("!", WHITE)),
				),
				leads_to="shop",
			),
			Page(
				name="shop",
				texts=(
					(("Va choisir le tien dans le ", WHITE), ("/shop", GOLD), (" avant la prochaine partie !", WHITE)),
					(("Go and pick yours in the ", WHITE), ("/shop", GOLD), (" before the next game!", WHITE)),
				),
			),
		),
	),
	Npc(
		name="Fhara",
		position="2.49 70.26 23.07",
		yaw=9.47522,
		pose="LeftLeg:[332f,8f,352f],RightLeg:[326f,6f,0f],LeftArm:[344f,356f,0f],RightArm:[13f,352f,149f],Body:[0f,4f,0f]",
		color=13607145,
		held='offhand:{id:"blue_orchid",count:1}',
		blink={
			(1, 4): "#A5A5A5", (2, 4): "#A5A5A5", (5, 4): "#A5A5A5", (6, 4): "#A5A5A5",
			(1, 5): "#777777", (2, 5): "#777777", (5, 5): "#777777", (6, 5): "#777777",
		},
		mouth={(3, 7): "#8A3030", (4, 7): "#8A3030"},
		pages=(
			Page(
				name="greeting",
				texts=((("Je vous jure le jeu il est bien !", WHITE),), (("I swear, this game is really good!", WHITE),)),
				choices=(
					Choice(texts=("Quels sont tes 3 modes favoris ?", "What are your 3 favorite modes?"), leads_to="favorites"),
					Choice(texts=("Tu conseilles quoi dans le /shop ?", "What do you recommend in /shop?"), leads_to="advice"),
				),
			),
			Page(
				name="favorites",
				texts=(
					(("Pillars of Fortune", GOLD), (", ", WHITE), ("Block Party", GOLD), (" et ", WHITE), ("Moutron", GOLD), (" !", WHITE)),
					(("Pillars of Fortune", GOLD), (", ", WHITE), ("Block Party", GOLD), (" and ", WHITE), ("Moutron", GOLD), ("!", WHITE)),
				),
			),
			Page(
				name="advice",
				texts=(
					(("Rien n'est plus utile que ", WHITE), ("le rat", GOLD), (" !", WHITE)),
					(("Nothing is more useful than ", WHITE), ("the rat", GOLD), ("!", WHITE)),
				),
			),
		),
		tinted=True,
	),
)

