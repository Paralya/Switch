
#> switch:competitive/topaz/read_threshold
#
# @within	switch:competitive/topaz/gain with storage switch:competitive temp
#
# @args		first (unknown)
#

$execute store result score #threshold switch.competitive run data get storage switch:competitive temp.rows[$(first)].points

