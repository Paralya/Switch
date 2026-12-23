""" The signs of the map, written in the language most of the players of the session read: #sign_lang {ns}.competitive holds it, as {ns}.lang does. """
# Imports
from stewbeet import Mem, write_function

from .texts import per_lang


# Functions
def on_signs(command: str, **texts: object) -> str:
	""" One line per language, run for the one of the signs. The arguments are those of `per_lang`. """
	ns: str = Mem.ctx.project_id
	return per_lang(command, **texts).replace(f"@s {ns}.lang", f"#sign_lang {ns}.competitive")


def write_signs() -> None:
	""" Write signs/choose, run before anything is written on the map. French wins a tie. """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:competitive/signs/choose", f"""
{chr(10).join(f"execute store result score #reading_{lang} {ns}.competitive if entity @a[tag=!detached,scores={{{ns}.lang={lang}}}]" for lang in (0, 1))}
execute store success score #sign_lang {ns}.competitive if score #reading_1 {ns}.competitive > #reading_0 {ns}.competitive
""")

