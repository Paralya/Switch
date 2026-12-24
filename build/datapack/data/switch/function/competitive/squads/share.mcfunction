
#> switch:competitive/squads/share
#
# @within	switch:competitive/squads/tick {objective:"switch.temp.kills"}
#			switch:competitive/squads/tick {objective:"switch.temp.points"}
#			switch:competitive/squads/tick {objective:"golf_ball.shots"}
#
# @args		objective (string)
#

$execute as @a[tag=!detached] unless score @s $(objective) = @s switch.competitive.shared run function switch:competitive/squads/share_gain {objective:"$(objective)"}

