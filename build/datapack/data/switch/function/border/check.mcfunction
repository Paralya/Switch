
#> switch:border/check
#
# @within	switch:border/second with storage switch:border zone
#
# @args		west (unknown)
#			north (unknown)
#			size (unknown)
#

$execute in switch:game positioned $(west) -512 $(north) as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] unless entity @s[dx=$(size),dy=2048,dz=$(size)] run function switch:border/outside

