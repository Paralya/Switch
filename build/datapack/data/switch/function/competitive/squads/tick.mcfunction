
#> switch:competitive/squads/tick
#
# @within	switch:competitive/points/tick
#

execute if data storage switch:main {current_game:"thunder_spear"} run function switch:competitive/squads/share {objective:"switch.temp.kills"}
execute if data storage switch:main {current_game:"one_shot"} run function switch:competitive/squads/share {objective:"switch.temp.kills"}
execute if data storage switch:main {current_game:"snowball_painter"} run function switch:competitive/squads/share {objective:"switch.temp.points"}
execute if data storage switch:main {current_game:"minigolf"} run function switch:competitive/squads/share {objective:"golf_ball.shots"}
execute if data storage switch:main {current_game:"minigolf"} run function switch:competitive/squads/turns/tick
execute if data storage switch:main {current_game:"race"} run function switch:competitive/squads/turns/tick

