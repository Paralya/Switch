""" Rotations of the displays, as the quaternions x, y, z, w of their transformation. """
# Imports
import math

from .camera import Point

type Quaternion = tuple[float, float, float, float]

# Constants
STILL: Quaternion = (0, 0, 0, 1)
""" No rotation at all. """


# Functions
def spun(axis: Point, degrees: float) -> Quaternion:
	""" The rotation around an axis of any length.

	>>> [round(value, 2) for value in spun((0, 2, 0), 90)]
	[0.0, 0.71, 0.0, 0.71]
	"""
	size: float = math.sin(math.radians(degrees / 2)) / math.hypot(*axis)
	return (axis[0] * size, axis[1] * size, axis[2] * size, math.cos(math.radians(degrees / 2)))


def multiplied(a: Quaternion, b: Quaternion) -> Quaternion:
	""" The rotation that turns by `b`, then by `a`. """
	return (
		a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1],
		a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0],
		a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3],
		a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2],
	)


def rotated(point: Point, rotation: Quaternion) -> Point:
	x, y, z, _ = multiplied(multiplied(rotation, (*point, 0)), (-rotation[0], -rotation[1], -rotation[2], rotation[3]))
	return x, y, z

