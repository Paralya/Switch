
#> switch:competitive/vote/take
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/draw with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data modify storage switch:main selections append from storage switch:competitive temp.pool[$(rank)]
$data remove storage switch:competitive temp.pool[$(rank)]
execute unless score #size switch.competitive matches 2.. run data remove storage switch:main selections[-1].mention_fr
execute unless score #size switch.competitive matches 2.. run data remove storage switch:main selections[-1].mention_en

