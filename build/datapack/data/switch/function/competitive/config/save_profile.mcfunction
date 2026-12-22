
#> switch:competitive/config/save_profile
#
# @within	string in switch:competitive/dialog/profiles/main {name:\"$(name)\"}
#
# @args		name (string)
#

$data modify storage switch:competitive temp.name set value "$(name)"
execute if data storage switch:competitive temp{name:""} run return run function switch:competitive/dialog/profiles/main
$execute if data storage switch:competitive profiles[{name:"$(name)"}] run return run function switch:competitive/config/ask_overwrite

execute store result score #item switch.competitive if data storage switch:competitive profiles[]
execute if score #item switch.competitive matches 99.. run return run function switch:competitive/config/refuse_profile
$data modify storage switch:competitive profiles append value {name:"$(name)"}
data modify storage switch:competitive profiles[-1].config set from storage switch:competitive config
function switch:competitive/dialog/profiles/main

