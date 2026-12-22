""" The Topaz shop: points at any time, votes to strengthen or turn against someone while a vote is open, and gifts to another group.

What a group buys is told to its members only. An effect on the vote lasts one vote, and shows on the board once it closes.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..texts import message, per_lang
from ..topaz import topaz_text
from .common import NOTICES
from .gifts import write_gifts
from .pages import write_main_page, write_pages
from .prices import write_prices
from .purchases import write_points, write_vote_goods


# Functions
def write_shop() -> None:
	write_prices()
	write_main_page()
	write_pages()
	write_points()
	write_vote_goods()
	write_gifts()

	path: str = f"{Mem.ctx.project_id}:competitive/shop"
	for name, (fr, en) in NOTICES.items():
		texts: dict[str, JsonDict] = {lang: message({**topaz_text(text), "color": "red"}) for lang, text in (("fr", fr), ("en", en))}
		write_function(f"{path}/notice/{name}", per_lang(f"data modify storage {Mem.ctx.project_id}:competitive temp.notice set value TEXT", **texts))

