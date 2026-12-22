
#> switch:competitive/config/read
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/save_settings
#			switch:competitive/config/count
#			switch:competitive/config/load_profile
#			switch:competitive/open
#

execute store result score #duration switch.competitive run data get storage switch:competitive config.settings.duration
execute store result score #vote switch.competitive run data get storage switch:competitive config.settings.vote
execute store result score #options switch.competitive run data get storage switch:competitive config.settings.options
execute store result score #size switch.competitive run data get storage switch:competitive config.settings.size

