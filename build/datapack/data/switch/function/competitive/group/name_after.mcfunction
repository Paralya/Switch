
#> switch:competitive/group/name_after
#
# @within	switch:competitive/group/name_next with storage switch:competitive temp.named
#
# @args		group (unknown)
#			name (unknown)
#			color (unknown)
#

$data modify storage switch:competitive groups.$(group) merge value {fr:"$(name)",label_fr:["",{object:"player",player:{name:"$(name)"}},{text:" $(name)",color:"$(color)",bold:true}]}
$data modify storage switch:competitive groups.$(group) merge value {en:"$(name)",label_en:["",{object:"player",player:{name:"$(name)"}},{text:" $(name)",color:"$(color)",bold:true}]}

