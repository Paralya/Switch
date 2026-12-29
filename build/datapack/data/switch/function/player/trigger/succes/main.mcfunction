
#> switch:player/trigger/succes/main
#
# @within	(public)
#
# @args		player (unknown)
#

$execute unless entity $(player) run return run tellraw @s {"translate":"argument.entity.notfound.player","color":"#FF3347"}
$scoreboard players operation @s switch.succes_of = $(player) switch.id
scoreboard players set @s switch.trigger.succes 2
function switch:player/trigger/succes/entry

