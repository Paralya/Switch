""" Cinema bars of the intro: they close with the mode card, frame the map, and open up while the camera flies down to the player. """
# Imports
from beet import FragmentShader
from stewbeet import POST_SHADER_HEADER, Mem, post_uniform, timed_post_effect

from .shader import COVER_TICKS

# Constants
CLOSE_EFFECT: str = "intro/bars_close"
""" Slides the bars in while the mode card covers the lobby. """

HOLD_EFFECT: str = "intro/bars"
""" Bars without any motion: the client restarts the clock of every effect on a dimension change, which would slide them in again. """

OPEN_EFFECT: str = "intro/bars_open"
""" Added when the camera takes off, slides the bars out before it lands. """

BAR_HEIGHT: float = 40 / 360
""" Height of each bar, as a fraction of the screen's: the chat stops 40 GUI pixels above the bottom of a screen 360 of them high. """

OPEN_TICKS: tuple[int, int] = (22, 42)
""" Ticks of the flight between which the bars slide out. It lasts TRAVEL_TICKS (50), and the player gets control back at its end. """

BARS_FSH: str = """
uniform sampler2D ClockSampler;
uniform sampler2D InSampler;

layout(std140) uniform BarsConfig {
    float From;
    float To;
    float Start;
    float End;
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    float ticks = clock_elapsed(texture(ClockSampler, vec2(0.5)), GameTime);
    float bar = mix(From, To, smoothstep(Start, End, ticks));
    float lit = step(bar, texCoord.y) * step(bar, 1.0 - texCoord.y);
    fragColor = vec4(texture(InSampler, texCoord).rgb * lit, 1.0);
}
"""
""" Apply pass of every chain with bars. """


# Functions
def write_cinema_bars() -> None:
	""" Register the bars shader and its three chains. """
	ns: str = Mem.ctx.project_id
	Mem.ctx.assets[ns].fragment_shaders["post/bars"] = FragmentShader(
		f"{POST_SHADER_HEADER}\n#include <minecraft:globals.glsl>\n#include <{ns}:clock.glsl>\n{BARS_FSH}"
	)

	cinema_bars(CLOSE_EFFECT, (0.0, BAR_HEIGHT), (0, COVER_TICKS))
	cinema_bars(HOLD_EFFECT, (BAR_HEIGHT, BAR_HEIGHT), (0, 1))
	cinema_bars(OPEN_EFFECT, (BAR_HEIGHT, 0.0), OPEN_TICKS)


def cinema_bars(effect: str, heights: tuple[float, float], ticks: tuple[int, int]) -> None:
	""" Register a chain whose bars go from a height to another one between two ticks. """
	timed_post_effect(effect, f"{Mem.ctx.project_id}:post/bars", {"BarsConfig": [
		post_uniform("From", "float", heights[0]), post_uniform("To", "float", heights[1]),
		post_uniform("Start", "float", float(ticks[0])), post_uniform("End", "float", float(ticks[1])),
	]})

