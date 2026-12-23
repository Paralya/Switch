
#> switch:competitive/auction/circle/join
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/join
#

data modify storage switch:competitive temp.radius set value 7
execute store result storage switch:competitive temp.angle double 1 run random value 0..359
function switch:competitive/auction/circle/enter with storage switch:competitive temp

