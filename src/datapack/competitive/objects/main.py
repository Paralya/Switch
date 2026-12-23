""" The things a group buys or wins at the auctions, keeps, and uses during a vote. """
# Imports
from .common import write_common
from .coup import write_coup
from .effects import write_effects
from .pages import write_pages
from .powers import write_powers
from .votes import write_votes


# Functions
def write_objects() -> None:
	write_common()
	write_pages()
	write_votes()
	write_powers()
	write_coup()
	write_effects()

