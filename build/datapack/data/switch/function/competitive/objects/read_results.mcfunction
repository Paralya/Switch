
#> switch:competitive/objects/read_results
#
# @executed	as @a[tag=!...]
#
# @within	switch:competitive/objects/report with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #hex_result switch.competitive = #hex_result_$(group) switch.competitive
$scoreboard players operation #bless_result switch.competitive = #bless_result_$(group) switch.competitive

