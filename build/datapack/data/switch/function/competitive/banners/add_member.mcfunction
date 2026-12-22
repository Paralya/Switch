
#> switch:competitive/banners/add_member
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/banners/read with storage switch:competitive temp.members[0]
#			switch:competitive/banners/add_member with storage switch:competitive temp.members[0]
#
# @args		name (unknown)
#

$data modify storage switch:competitive temp.banner.fr append value {text:"",italic:false,color:"white",extra:[{object:"player",player:{name:"$(name)"}},{text:" $(name)"}]}
$data modify storage switch:competitive temp.banner.en append value {text:"",italic:false,color:"white",extra:[{object:"player",player:{name:"$(name)"}},{text:" $(name)"}]}
data remove storage switch:competitive temp.members[0]
execute if data storage switch:competitive temp.members[0] run function switch:competitive/banners/add_member with storage switch:competitive temp.members[0]

