
#> switch:competitive/squads/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/points/begin
#

scoreboard players set #squads switch.competitive 0
execute unless score #size switch.competitive matches 2.. run return 0
execute if data storage switch:main {current_game:"castagne"} run return run function switch:competitive/squads/begin/castagne
execute if data storage switch:main {current_game:"pillars_of_fortune"} run return run function switch:competitive/squads/begin/pillars_of_fortune
execute if data storage switch:main {current_game:"sus_ouistiti"} run return run function switch:competitive/squads/begin/sus_ouistiti
execute if data storage switch:main {current_game:"thunder_spear"} run return run function switch:competitive/squads/begin/thunder_spear
execute if data storage switch:main {current_game:"one_shot"} run return run function switch:competitive/squads/begin/one_shot
execute if data storage switch:main {current_game:"snowball_painter"} run return run function switch:competitive/squads/begin/snowball_painter
execute if data storage switch:main {current_game:"minigolf"} run return run function switch:competitive/squads/begin/minigolf
execute if data storage switch:main {current_game:"race"} run return run function switch:competitive/squads/begin/race

