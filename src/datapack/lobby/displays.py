""" The lobby boards: jump leaderboards and the global statistics displays. """
# Imports
import math

from stewbeet import McFunction, Mem, write_function

from .stat_boards import STAT_BOARDS, StatBoard


# Functions
def write_displays() -> None:
	""" Write switch:lobby/second, which refreshes every board once per second. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby"

	# /second
	# Jump best times leaderboards: (x, y, z, jump key, display uuid)
	jump_displays: list[tuple[int, float, int, str, str]] = [
		(-8, 81.5, -22, "green", "20180612-2024-2025-2026-201000000001"),
		(22, 88.5, 0, "white", "20180612-2024-2025-2026-201000000002"),
		(0, 81.5, -39, "blue", "20180612-2024-2025-2026-201000000003"),
		(33, 83.5, 47, "dripstone", "20180612-2024-2025-2026-201000000004"),
		(63, 88.5, 10, "yellow", "20180612-2024-2025-2026-201000000005"),
		(-26, 91.5, 15, "red", "20180612-2024-2025-2026-201000000006"),
		(44, 86.5, 82, "duality", "20180612-2024-2025-2026-201000000007"),
		(-44, 93.5, 27, "pink", "20180612-2024-2025-2026-201000000008"),
		(-20, 75.5, -78, "brown", "20180612-2024-2025-2026-201000000009"),
		(-42, 94.5, 32, "purple", "20180612-2024-2025-2026-201000000010"),
		(-123, 79.5, -11, "bricks", "20180612-2024-2025-2026-201000000011"),
		(-83, 100.5, 71, "graviglitch", "20180612-2024-2025-2026-201000000012"),
		(36, 83.5, -73, "obsidian", "20180612-2024-2025-2026-201000000013"),
	]
	def board(x: float, y: float, z: float, path: str, uuid: str, distance: str, summon: str) -> McFunction:
		""" Lines keeping one display alive while a player is within `distance`, without any macro call per second.

		Macro functions cache only 8 argument sets, so one shared macro ticking every board was re-parsed for each of them.
		The kill leaves the score at 1 for one second, until the uuid check sees the display gone.
		"""
		state: str = f"#display_{path} {ns}.data"
		return f"""
execute if score {state} matches 1 unless entity {uuid} run scoreboard players set {state} 0
execute if score {state} matches 1 positioned {x} {y} {z} unless entity @a[distance={distance}] run kill {uuid}
execute unless score {state} matches 1 positioned {x} {y} {z} if entity @a[distance={distance}] run {summon}
""".strip()

	jump_display_lines: str = "\n".join(
		board(x, y, z, f"jump_{key}", uuid, "..64", f'function {ns}:stats/display/jump_times_summon {{jump:"{key}",path:"jump_{key}",label:"Best Times",uuid:"{uuid}"}}')
		for x, y, z, key, uuid in jump_displays
	)

	# /boards/<alley>
	alleys: dict[str, list[StatBoard]] = {}
	for stat in STAT_BOARDS:
		alleys.setdefault(stat.alley, []).append(stat)

	alley_checks: list[McFunction] = []
	for alley, stats in alleys.items():
		write_function(f"{path}/boards/{alley}", "\n".join(
			board(s.x, s.y, s.z, s.path, s.uuid, f"0.1..{s.reach}", f'function {ns}:stats/display/summon {{path:"{s.path}",label:"{s.label}",uuid:"{s.uuid}",mode:{1 if s.mode == 3 else s.mode}}}')
			for s in stats
		))

		center: list[float] = [(min(axis) + max(axis)) / 2 for axis in zip(*((s.x, s.y, s.z) for s in stats), strict=True)]
		reach: int = math.ceil(max(math.dist(center, (s.x, s.y, s.z)) + s.reach for s in stats))
		state: str = f"#boards_{alley} {ns}.data"
		alley_checks.append(f"""
execute store success score #alley_nearby {ns}.data positioned {center[0]} {center[1]} {center[2]} if entity @a[distance=..{reach}]
execute if score #alley_nearby {ns}.data matches 1 run function {ns}:lobby/boards/{alley}
execute if score #alley_nearby {ns}.data matches 0 if score {state} matches 1 run function {ns}:lobby/boards/{alley}
scoreboard players operation {state} = #alley_nearby {ns}.data""".strip())

	write_function(f"{path}/second", f"""
# If players in the lobby, show title action bar with the current game and number of players
function {ns}:player/detached_action_bar

# Jumps best times leaderboards
{jump_display_lines}

# Black holes (lobby and tutorial area), width and height only size the culling box: past 204800 cubic blocks Sodium never culls them
execute positioned 0 69 0 if loaded ~ ~ ~ unless entity 20180612-2024-2025-2026-000000000001 run summon item_display ~ ~ ~ {{UUID:uuid("20180612-2024-2025-2026-000000000001"),item:{{id:"stone",count:1,components:{{"item_model":"{ns}:bg_black_hole"}}}},Tags:["{ns}.black_hole_lobby"],transformation:{{scale:[-300f,-200f,-300f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}},view_range:4.0f,width:300f,height:200f}}
execute positioned -500 69 -500 if loaded ~ ~ ~ unless entity 20180612-2024-2025-2026-000000000002 run summon item_display ~ ~ ~ {{UUID:uuid("20180612-2024-2025-2026-000000000002"),item:{{id:"stone",count:1,components:{{"item_model":"{ns}:bg_black_hole"}}}},Tags:["{ns}.black_hole_tutorial"],transformation:{{scale:[-100f,-100f,-100f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}},view_range:4.0f,width:100f,height:100f}}

# Minigames stats, one player check per alley slice: a slice nobody is near runs once more to kill its boards, then stays idle
{"\n\n".join(alley_checks)}

# Boards decorations: Fireblast fireball, Memory mine and Spectres game particles, GlassRunner snowballs
execute unless entity 20180612-2024-2025-2026-119000000004 run summon small_fireball 6 70.42 124.5 {{UUID:uuid("20180612-2024-2025-2026-119000000004")}}
execute if predicate {ns}:chance/0.25 run particle dust{{color:[1.0,0.0,0.0],scale:1.0}} -5 69.55 114 0 0 0 0 1 normal
particle dolphin -15 70.1 4 0.2 0 0.2 0 2 normal
execute unless entity 20180612-2024-2025-2026-139000000004 run summon snowball -80.42 72.20 6.05 {{NoGravity:1b,UUID:uuid("20180612-2024-2025-2026-139000000004")}}
execute unless entity 20180612-2024-2025-2026-139000000005 run summon snowball -80.48 73.40 7.30 {{NoGravity:1b,UUID:uuid("20180612-2024-2025-2026-139000000005")}}
""")

