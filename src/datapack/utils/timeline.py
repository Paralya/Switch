""" Timelines: commands run at given ticks after a start, for the sequences a client plays on its own clock. """
# Imports
from stewbeet import Mem, write_function


# Functions
def timeline_start(name: str) -> str:
	""" Commands that start a timeline. `#<name>_active` is then 1, and its tick is to be run until something sets it back to 0. """
	ns: str = Mem.ctx.project_id
	return f"""scoreboard players set #{name}_step {ns}.data 0
scoreboard players set #{name}_ticks {ns}.data 0
scoreboard players set #{name}_active {ns}.data 1"""


def write_timeline(name: str, path: str, events: list[tuple[int, str]], stopwatch: bool = False) -> None:
	""" Write `<path>/tick` and one `<path>/step_N` per event.

	Args:
		events:    Ticks since the start and the commands to run then, in order.
		stopwatch: Whether a lagging server catches up with the wall clock, on the stopwatch `<name>` restarted along with the timeline.
	"""
	ns: str = Mem.ctx.project_id
	steps: str = "\n".join(
		f"execute if score #{name}_step {ns}.data matches {step} if score #{name}_cs {ns}.data matches {tick * 5}.. run function {path}/step_{step}"
		for step, (tick, _) in enumerate(events)
	)

	# Even with a stopwatch, the tick count keeps the timeline going if the command is missing
	catch_up: str = f"""
execute store result score #{name}_sw {ns}.data run stopwatch query {ns}:{name} 100
scoreboard players operation #{name}_cs {ns}.data > #{name}_sw {ns}.data""" if stopwatch else ""
	write_function(f"{path}/tick", f"""
scoreboard players add #{name}_ticks {ns}.data 1
scoreboard players operation #{name}_cs {ns}.data = #{name}_ticks {ns}.data
scoreboard players operation #{name}_cs {ns}.data *= #5 {ns}.data{catch_up}
{steps}
""")
	for step, (_, commands) in enumerate(events):
		write_function(f"{path}/step_{step}", f"{commands}\nscoreboard players add #{name}_step {ns}.data 1")

