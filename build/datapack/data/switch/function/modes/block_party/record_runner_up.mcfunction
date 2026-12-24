
#> switch:modes/block_party/record_runner_up
#
# @executed	as @a[tag=!detached,gamemode=!spectator,sort=random] & at @s
#
# @within	switch:modes/block_party/death
#

function switch:utils/read_profile
data modify storage switch:temp block_party_wave append from storage switch:temp profile.name

