""" The Topaz shop: points, goods the group keeps for the vote of its choice, and gifts to another group.

What a group buys is told to its members only. Its effect on a vote shows on the board once the vote closes.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..texts import message, per_lang, refusal
from ..topaz import topaz_text
from .common import NOTICES
from .gifts import write_gifts
from .pages import write_main_page
from .prices import write_prices
from .purchases import write_purchases


# Functions
def write_shop() -> None:
	write_prices()
	write_main_page()
	write_purchases()
	write_gifts()

	path: str = f"{Mem.ctx.project_id}:competitive/shop"
	for name, (fr, en) in NOTICES.items():
		texts: dict[str, JsonDict] = {lang: message(refusal(topaz_text(text))) for lang, text in (("fr", fr), ("en", en))}
		write_function(f"{path}/notice/{name}", per_lang(f"data modify storage {Mem.ctx.project_id}:competitive temp.notice set value TEXT", **texts))

