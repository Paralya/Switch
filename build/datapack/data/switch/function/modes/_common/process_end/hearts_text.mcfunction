
#> switch:modes/_common/process_end/hearts_text
#
# @executed	as @r[tag=!detached,gamemode=!spectator]
#
# @within	switch:modes/_common/process_end/hearts with storage switch:temp hearts
#
# @args		whole (unknown)
#			tenths (unknown)
#

$data modify storage switch:temp hearts merge value {fr:"$(whole)",en:"$(whole)"}
$execute unless score #tenths switch.data matches 0 run data modify storage switch:temp hearts merge value {fr:"$(whole),$(tenths)",en:"$(whole).$(tenths)"}

