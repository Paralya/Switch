
#> switch:competitive/config/read
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/set
#			switch:competitive/config/describe
#			switch:competitive/config/count
#			switch:competitive/config/load_profile
#			switch:competitive/open
#

execute unless data storage switch:competitive config.settings.duration run data modify storage switch:competitive config.settings.duration set value 180
execute store result score #duration switch.competitive run data get storage switch:competitive config.settings.duration
execute unless data storage switch:competitive config.settings.hide run data modify storage switch:competitive config.settings.hide set value -1
execute store result score #hide switch.competitive run data get storage switch:competitive config.settings.hide
execute unless data storage switch:competitive config.settings.vote run data modify storage switch:competitive config.settings.vote set value 60
execute store result score #vote switch.competitive run data get storage switch:competitive config.settings.vote
execute unless data storage switch:competitive config.settings.options run data modify storage switch:competitive config.settings.options set value 4
execute store result score #options switch.competitive run data get storage switch:competitive config.settings.options
execute unless data storage switch:competitive config.settings.size run data modify storage switch:competitive config.settings.size set value 2
execute store result score #size switch.competitive run data get storage switch:competitive config.settings.size

