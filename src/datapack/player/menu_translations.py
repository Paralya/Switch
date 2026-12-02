# Imports
from stewbeet import Mem, write_function

from ...resource_pack.intro.text import vanilla_glyphs
from ..community.panel import space
from .trigger_succes import SUCCES_CATEGORIES


def write_menu_translations() -> None:
	""" Write the messages of the rating, stats and succes menus. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player/translations"

	# /trigger_rating_display
	write_function(f"{path}/trigger_rating_display", rf"""
# French
tellraw @s[scores={{{ns}.lang=0}}] ["\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Liste des mini-jeux :"}}]

# English
tellraw @s[scores={{{ns}.lang=1}}] ["\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Minigames list:"}}]
""")

	# /trigger_rating_display_loop
	write_function(f"{path}/trigger_rating_display_loop", f"""
# French
$execute if score #digits {ns}.data matches ..9 run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"aqua","hover_event":{{"action":"show_text","value":{{"text":"Cliquez pour noter","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index_hundred)"}}}},{{"nbt":"name_fr","storage":"{ns}:temp","interpret":true,"color":"dark_aqua"}},{{"nbt":"pad_fr","storage":"{ns}:temp","interpret":true,"font":"{ns}:community"}},{{"text":" avec un score de "}},{{"text":"$(int).0$(digits)","color":"yellow"}},{{"text":" (","color":"gray"}},{{"score":{{"name":"#nb_ratings","objective":"{ns}.data"}},"color":"gray"}},{{"text":" notes)","color":"gray"}}]
$execute if score #digits {ns}.data matches 10.. run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"aqua","hover_event":{{"action":"show_text","value":{{"text":"Cliquez pour noter","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index_hundred)"}}}},{{"nbt":"name_fr","storage":"{ns}:temp","interpret":true,"color":"dark_aqua"}},{{"nbt":"pad_fr","storage":"{ns}:temp","interpret":true,"font":"{ns}:community"}},{{"text":" avec un score de "}},{{"text":"$(int).$(digits)","color":"yellow"}},{{"text":" (","color":"gray"}},{{"score":{{"name":"#nb_ratings","objective":"{ns}.data"}},"color":"gray"}},{{"text":" notes)","color":"gray"}}]

# English
$execute if score #digits {ns}.data matches ..9 run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"aqua","hover_event":{{"action":"show_text","value":{{"text":"Click to rate","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index_hundred)"}}}},{{"nbt":"name_en","storage":"{ns}:temp","interpret":true,"color":"dark_aqua"}},{{"nbt":"pad_en","storage":"{ns}:temp","interpret":true,"font":"{ns}:community"}},{{"text":" with a score of "}},{{"text":"$(int).0$(digits)","color":"yellow"}},{{"text":" (","color":"gray"}},{{"score":{{"name":"#nb_ratings","objective":"{ns}.data"}},"color":"gray"}},{{"text":" ratings)","color":"gray"}}]
$execute if score #digits {ns}.data matches 10.. run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"aqua","hover_event":{{"action":"show_text","value":{{"text":"Click to rate","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index_hundred)"}}}},{{"nbt":"name_en","storage":"{ns}:temp","interpret":true,"color":"dark_aqua"}},{{"nbt":"pad_en","storage":"{ns}:temp","interpret":true,"font":"{ns}:community"}},{{"text":" with a score of "}},{{"text":"$(int).$(digits)","color":"yellow"}},{{"text":" (","color":"gray"}},{{"score":{{"name":"#nb_ratings","objective":"{ns}.data"}},"color":"gray"}},{{"text":" ratings)","color":"gray"}}]
""")

	# /trigger_rating_note
	write_function(f"{path}/trigger_rating_note", f"""
# French
$execute if score #temp {ns}.data matches 1 run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Vous avez voté pour $(digits) étoile !","color":"green"}}]
$execute if score #temp {ns}.data matches 2.. run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Vous avez voté pour $(digits) étoiles !","color":"green"}}]

# English
$execute if score #temp {ns}.data matches 1 run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"You voted for $(digits) star!","color":"green"}}]
$execute if score #temp {ns}.data matches 2.. run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"You voted for $(digits) stars!","color":"green"}}]
""")

	# /trigger_rating_print
	write_function(f"{path}/trigger_rating_print", f"""
# French
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"[","color":"aqua"}},{{"nbt":"minigames[{{index:$(index)}}].name_fr","storage":"{ns}:main","interpret":true,"color":"aqua"}},{{"text":"] ","color":"aqua"}},{{"text":"Notez ce mini-jeu : ","color":"white"}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Noter 1 étoile","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)01"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Noter 2 étoiles","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)02"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Noter 3 étoiles","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)03"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Noter 4 étoiles","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)04"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Noter 5 étoiles","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)05"}}}}]
execute if data storage {ns}:temp temp if data storage {ns}:temp {{temp:1}} run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Votre vote actuel est de ","color":"gold"}},{{"nbt":"temp","storage":"{ns}:temp","plain":true,"color":"yellow"}},{{"text":" étoile."}}]
execute if data storage {ns}:temp temp unless data storage {ns}:temp {{temp:1}} run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Votre vote actuel est de ","color":"gold"}},{{"nbt":"temp","storage":"{ns}:temp","plain":true,"color":"yellow"}},{{"text":" étoiles."}}]
execute unless data storage {ns}:temp temp run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Aucun vote actuel pour ce mini-jeu","color":"gold"}}]

# English
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"[","color":"aqua"}},{{"nbt":"minigames[{{index:$(index)}}].name_en","storage":"{ns}:main","interpret":true,"color":"aqua"}},{{"text":"] ","color":"aqua"}},{{"text":"Note this minigame: ","color":"white"}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Rate 1 star","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)01"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Rate 2 stars","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)02"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Rate 3 stars","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)03"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Rate 4 stars","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)04"}}}},{{"text":"✮","color":"yellow","hover_event":{{"action":"show_text","value":{{"text":"Rate 5 stars","color":"gray"}}}},"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.rating set $(index)05"}}}}]
execute if data storage {ns}:temp temp if data storage {ns}:temp {{temp:1}} run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"Your current vote is ","color":"gold"}},{{"nbt":"temp","storage":"{ns}:temp","plain":true,"color":"yellow"}},{{"text":" star."}}]
execute if data storage {ns}:temp temp unless data storage {ns}:temp {{temp:1}} run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"Your current vote is ","color":"gold"}},{{"nbt":"temp","storage":"{ns}:temp","plain":true,"color":"yellow"}},{{"text":" stars."}}]
execute unless data storage {ns}:temp temp run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"No current votes for this mini-game","color":"gold"}}]
""")

	# /trigger_stats_display_loop
	write_function(f"{path}/trigger_stats_display_loop", rf"""
# French
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"gold","hover_event":{{"action":"show_text","value":[{{"text":"Total de parties jouées : ","color":"gray"}},{{"text":"$(count)\n","color":"white"}},{{"text":"Total de parties gagnées : "}},{{"text":"$(wins)\n","color":"white"}},{{"text":"Pourcentage de victoire : "}},{{"text":"$(winrate)%\n","color":"white"}}]}}}},{{"text":"$(count) ","color":"yellow"}},{{"text":"$(name_fr)","underlined":true}},{{"text":"$(pad_fr)","font":"{ns}:community"}},{{"text":" dont "}},{{"text":"$(wins)","color":"yellow"}},{{"text":" victoires "}},{{"text":"($(winrate)%)","color":"green"}}]

# English
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"gold","hover_event":{{"action":"show_text","value":[{{"text":"Total games played: ","color":"gray"}},{{"text":"$(count)\n","color":"white"}},{{"text":"Total games won: "}},{{"text":"$(wins)\n","color":"white"}},{{"text":"Win percentage: "}},{{"text":"$(winrate)%\n","color":"white"}}]}}}},{{"text":"$(count) ","color":"yellow"}},{{"text":"$(name_en)","underlined":true}},{{"text":"$(pad_en)","font":"{ns}:community"}},{{"text":" including "}},{{"text":"$(wins)","color":"yellow"}},{{"text":" wins "}},{{"text":"($(winrate)%)","color":"green"}}]
""")

	# /trigger_stats_main
	write_function(f"{path}/trigger_stats_main", rf"""
# French
execute if data storage {ns}:main input{{player:"@s"}} run tellraw @s[scores={{{ns}.lang=0}}] ["",{{"nbt":"ParalyaStats","storage":"{ns}:main","interpret":true}},{{"text":" Voici vos statistiques :\n"}}]
$execute unless data storage {ns}:main input{{player:"@s"}} run tellraw @s[scores={{{ns}.lang=0}}] ["",{{"nbt":"ParalyaStats","storage":"{ns}:main","interpret":true}},{{"text":" Voici les statistiques de $(player) :\n"}}]
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.kills"}},"color":"gold"}},{{"text":" kills"}}]
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.deaths"}},"color":"gold"}},{{"text":" morts"}}]
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.advancements"}},"color":"gold"}},{{"text":" succès débloqués"}}]
$tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"➤ ","color":"yellow","hover_event":{{"action":"show_text","value":[{{"text":"Total de parties jouées : ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.played"}},"color":"white"}},{{"text":"\nTotal de parties gagnées : ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.wins"}},"color":"white"}},{{"text":"\nPourcentage de victoire : ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.winrate"}},"color":"white"}},{{"text":"%","color":"white"}}]}}}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.played"}},"color":"gold"}},{{"text":" parties jouées","underlined":true}},{{"text":" dont "}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.wins"}},"color":"gold"}},{{"text":" victoires "}},{{"text":"(","color":"green"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.winrate"}},"color":"green"}},{{"text":"%)","color":"green"}}]

# English
execute if data storage {ns}:main input{{player:"@s"}} run tellraw @s[scores={{{ns}.lang=1}}] ["",{{"nbt":"ParalyaStats","storage":"{ns}:main","interpret":true}},{{"text":" Here are your statistics:\n"}}]
$execute unless data storage {ns}:main input{{player:"@s"}} run tellraw @s[scores={{{ns}.lang=1}}] ["",{{"nbt":"ParalyaStats","storage":"{ns}:main","interpret":true}},{{"text":" Here are $(player)'s statistics:\n"}}]
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.kills"}},"color":"gold"}},{{"text":" kills"}}]
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.deaths"}},"color":"gold"}},{{"text":" deaths"}}]
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"yellow"}},{{"score":{{"name":"$(player)","objective":"{ns}.advancements"}},"color":"gold"}},{{"text":" advancements unlocked"}}]
$tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"➤ ","color":"yellow","hover_event":{{"action":"show_text","value":[{{"text":"Total games played: ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.played"}},"color":"white"}},{{"text":"\nTotal games won: ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.wins"}},"color":"white"}},{{"text":"\nWin percentage: ","color":"gray"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.winrate"}},"color":"white"}},{{"text":"%","color":"white"}}]}}}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.played"}},"color":"gold"}},{{"text":" games played","underlined":true}},{{"text":" including "}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.wins"}},"color":"gold"}},{{"text":" wins "}},{{"text":"(","color":"green"}},{{"score":{{"name":"$(player)","objective":"{ns}.stats.winrate"}},"color":"green"}},{{"text":"%)","color":"green"}}]
""")

	# /trigger_succes_line (macro: an entry of storage switch:advancements all, whose percentages storage switch:temp temp also holds)
	percent: str = rf"""{{"nbt":"temp.percent.int","storage":"{ns}:temp","plain":true,"color":"dark_aqua"}},{{"text":",","color":"dark_aqua"}},{{"nbt":"temp.percent.digits","storage":"{ns}:temp","plain":true,"color":"dark_aqua"}}"""
	hover_fr: str = rf"""{{"action":"show_text","value":[{{"text":"[$(name)]\n","color":"$(color)"}},{{"text":"$(description)\n","color":"white"}},{percent},{{"text":"% de réussite soit $(total) joueurs","color":"aqua"}},{{"text":"\n\n[Proposé par $(auteur)]","color":"gray"}}]}}"""
	hover_en: str = rf"""{{"action":"show_text","value":[{{"text":"[$(name)]\n","color":"$(color)"}},{{"text":"$(desc_en)\n","color":"white"}},{percent},{{"text":"% success or $(total) players","color":"aqua"}},{{"text":"\n\n[Suggested by $(auteur)]","color":"gray"}}]}}"""
	done: str = f"@s[advancements={{{ns}:visible/$(id)=true}}]"
	glyphs = vanilla_glyphs()
	symbol: int = max(glyphs["✔"].advance, glyphs["✘"].advance)

	def mark(char: str, color: str) -> str:
		""" A bold done or missing sign, padded to the width of the wider one so the names after it line up.

		It uses the Unifont, since the packs the server sends put the Twemoji emoji in the default font, where the check mark has another width.
		"""
		return (
			f'{{"text":"{char}","color":"{color}","bold":true,"font":"minecraft:uniform"}},'
			f'{{"text":"{space(symbol - glyphs[char].advance)}","font":"{ns}:community"}}'
		)

	write_function(f"{path}/trigger_succes_line", rf"""
# French
$execute if entity {done} run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"","hover_event":{hover_fr}}},{mark("✔", "green")},{{"text":" [$(name)] ","color":"$(color)"}},{{"text":"$(pad)","font":"{ns}:community"}},{{"text":"avec ","color":"aqua"}},{percent},{{"text":"% de réussite","color":"aqua"}}]
$execute unless entity {done} run tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"","hover_event":{hover_fr}}},{mark("✘", "red")},{{"text":" [$(name)] ","color":"$(color)"}},{{"text":"$(pad)","font":"{ns}:community"}},{{"text":"avec ","color":"gray"}},{percent},{{"text":"% de réussite","color":"gray"}}]

# English
$execute if entity {done} run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"","hover_event":{hover_en}}},{mark("✔", "green")},{{"text":" [$(name)] ","color":"$(color)"}},{{"text":"$(pad)","font":"{ns}:community"}},{{"text":"with ","color":"aqua"}},{percent},{{"text":"% success","color":"aqua"}}]
$execute unless entity {done} run tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"","hover_event":{hover_en}}},{mark("✘", "red")},{{"text":" [$(name)] ","color":"$(color)"}},{{"text":"$(pad)","font":"{ns}:community"}},{{"text":"with ","color":"gray"}},{percent},{{"text":"% success","color":"gray"}}]
""")

	# /trigger_succes_header, the view's name and, out of the community one, how many of its advancements the player has
	count: str = f'{{"text":" (","color":"gray"}},{{"score":{{"name":"#succes_done","objective":"{ns}.data"}},"color":"green"}},{{"text":" / ","color":"gray"}},{{"score":{{"name":"#succes_count","objective":"{ns}.data"}},"color":"gray"}},{{"text":")","color":"gray"}}'
	mode: str = f'{{"nbt":"current_game_name","storage":"{ns}:main","interpret":true,"color":"yellow"}}'
	def header(code: int, lang: int, title: str) -> str:
		word: str = ("Succès : ", "Advancements: ")[lang]
		return f'execute if score #succes_category {ns}.data matches {code} run tellraw @s[scores={{{ns}.lang={lang}}}] ["\\n",{{"text":"=== ","color":"dark_aqua"}},{{"text":"{word}","color":"aqua"}},{title},{{"text":" ===","color":"dark_aqua"}}]'
	write_function(f"{path}/trigger_succes_header", "\n".join((
		*(header(0, lang, f"{mode},{count}") for lang in (0, 1)),
		*(
			header(category.code, lang, f'{{"text":"{(category.name_fr, category.name_en)[lang]}","color":"{"yellow" if category.storage else "light_purple"}"}}' + (f",{count}" if category.storage else ""))
			for category in SUCCES_CATEGORIES for lang in (0, 1)
		),
	)))

	# /trigger_succes_categories, under the opening view
	def links(lang: int) -> str:
		return ",".join(
			f'{{"text":" [{(category.name_fr, category.name_en)[lang]}]","color":"aqua","click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set {category.code}01"}},"hover_event":{{"action":"show_text","value":"{("Voir la catégorie", "Open the category")[lang]}"}}}}'
			for category in SUCCES_CATEGORIES
		)
	write_function(f"{path}/trigger_succes_categories", f"""
# French
tellraw @s[scores={{{ns}.lang=0}}] [{{"text":"Autres :","color":"gray"}},{links(0)}]

# English
tellraw @s[scores={{{ns}.lang=1}}] [{{"text":"Others:","color":"gray"}},{links(1)}]
""")

	# /trigger_succes_pages (macro: prev and next, the trigger values of the neighbour pages, prev_page, page, next_page and pages)
	def pages(lang: int, previous: bool, following: bool) -> str:
		parts: list[str] = []
		if previous:
			parts.append(f'{{"text":"[< Page $(prev_page)] ","color":"aqua","click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set $(prev)"}},"hover_event":{{"action":"show_text","value":"{("Page précédente", "Previous page")[lang]}"}}}}')
		parts.append('{"text":"Page $(page) / $(pages)","color":"gray"}')
		if following:
			parts.append(f'{{"text":" [Page $(next_page) >]","color":"aqua","click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set $(next)"}},"hover_event":{{"action":"show_text","value":"{("Page suivante", "Next page")[lang]}"}}}}')
		parts.append(f'{{"text":" [Menu]","color":"gold","click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set 1"}},"hover_event":{{"action":"show_text","value":"{("Revenir au menu", "Back to the menu")[lang]}"}}}}')
		first: str = "matches 2.." if previous else "matches 1"
		last: str = f"< #succes_pages {ns}.data" if following else f"= #succes_pages {ns}.data"
		return f'$execute if score #succes_page {ns}.data {first} if score #succes_page {ns}.data {last} run tellraw @s[scores={{{ns}.lang={lang}}}] [{",".join(parts)}]'
	write_function(f"{path}/trigger_succes_pages", "\n".join(
		pages(lang, previous, following) for lang in (0, 1) for previous in (False, True) for following in (False, True)
	))

