
# Imports
from .ambiance import write_ambiances
from .banners import write_banner_looks
from .competitive import write_thaw_effects
from .dialogue.main import write_dialogue_box
from .intro.bars import write_cinema_bars
from .intro.card import write_intro_effects
from .intro.role import write_role_effects
from .intro.text import Glyph, vanilla_glyphs
from .jump_icons import write_jump_icons
from .lobby_gui import write_lobby_gui
from .prestige.badges import write_badges
from .prestige.effects import write_effects, write_subtitle_font
from .shaders import write_shaders
from .sky.shader import write_sky_shader
from .sounds import write_sounds
from .suggestion_page import write_suggestion_page
from .text_shader import write_text_shader
from .textures import write_textures
from .welcome.effects import write_welcome_effects


def load_resource_pack_json() -> None:
	""" Build the hand-authored resource pack content explicitly in Python (sounds.json,
		GLSL shaders, tooltip textures, lobby inventory overlay, lobby jump icons, page of a suggestion, dialogue box). Binary warden sound overrides are co-located in the
		warden_escape mode (registered from its resources.py). """
	write_sounds()
	write_shaders()
	write_sky_shader()
	glyphs: dict[str, Glyph] = vanilla_glyphs()
	write_intro_effects(glyphs)
	write_cinema_bars()
	write_role_effects(glyphs)
	write_ambiances()
	write_textures()
	write_lobby_gui()
	write_jump_icons()
	write_suggestion_page()
	write_dialogue_box(glyphs)
	write_effects(glyphs)
	write_badges()
	write_text_shader()
	write_subtitle_font()
	write_thaw_effects()
	write_banner_looks()
	write_welcome_effects(glyphs)

