
#> switch:competitive/config/set
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/lower_duration {key:duration,number:240}
#			switch:competitive/config/lower_duration {key:duration,number:210}
#			switch:competitive/config/lower_duration {key:duration,number:180}
#			switch:competitive/config/lower_duration {key:duration,number:150}
#			switch:competitive/config/lower_duration {key:duration,number:120}
#			switch:competitive/config/lower_duration {key:duration,number:90}
#			switch:competitive/config/lower_duration {key:duration,number:60}
#			switch:competitive/config/lower_duration {key:duration,number:45}
#			switch:competitive/config/lower_duration {key:duration,number:30}
#			switch:competitive/config/raise_duration {key:duration,number:45}
#			switch:competitive/config/raise_duration {key:duration,number:60}
#			switch:competitive/config/raise_duration {key:duration,number:90}
#			switch:competitive/config/raise_duration {key:duration,number:120}
#			switch:competitive/config/raise_duration {key:duration,number:150}
#			switch:competitive/config/raise_duration {key:duration,number:180}
#			switch:competitive/config/raise_duration {key:duration,number:210}
#			switch:competitive/config/raise_duration {key:duration,number:240}
#			switch:competitive/config/raise_duration {key:duration,number:300}
#			switch:competitive/config/lower_hide {key:hide,number:90}
#			switch:competitive/config/lower_hide {key:hide,number:60}
#			switch:competitive/config/lower_hide {key:hide,number:45}
#			switch:competitive/config/lower_hide {key:hide,number:30}
#			switch:competitive/config/lower_hide {key:hide,number:20}
#			switch:competitive/config/lower_hide {key:hide,number:15}
#			switch:competitive/config/lower_hide {key:hide,number:10}
#			switch:competitive/config/lower_hide {key:hide,number:0}
#			switch:competitive/config/lower_hide {key:hide,number:-1}
#			switch:competitive/config/raise_hide {key:hide,number:0}
#			switch:competitive/config/raise_hide {key:hide,number:10}
#			switch:competitive/config/raise_hide {key:hide,number:15}
#			switch:competitive/config/raise_hide {key:hide,number:20}
#			switch:competitive/config/raise_hide {key:hide,number:30}
#			switch:competitive/config/raise_hide {key:hide,number:45}
#			switch:competitive/config/raise_hide {key:hide,number:60}
#			switch:competitive/config/raise_hide {key:hide,number:90}
#			switch:competitive/config/raise_hide {key:hide,number:120}
#			switch:competitive/config/lower_vote {key:vote,number:45}
#			switch:competitive/config/lower_vote {key:vote,number:30}
#			switch:competitive/config/lower_vote {key:vote,number:20}
#			switch:competitive/config/lower_vote {key:vote,number:15}
#			switch:competitive/config/raise_vote {key:vote,number:20}
#			switch:competitive/config/raise_vote {key:vote,number:30}
#			switch:competitive/config/raise_vote {key:vote,number:45}
#			switch:competitive/config/raise_vote {key:vote,number:60}
#			switch:competitive/config/lower_options {key:options,number:6}
#			switch:competitive/config/lower_options {key:options,number:5}
#			switch:competitive/config/lower_options {key:options,number:4}
#			switch:competitive/config/lower_options {key:options,number:3}
#			switch:competitive/config/lower_options {key:options,number:2}
#			switch:competitive/config/raise_options {key:options,number:3}
#			switch:competitive/config/raise_options {key:options,number:4}
#			switch:competitive/config/raise_options {key:options,number:5}
#			switch:competitive/config/raise_options {key:options,number:6}
#			switch:competitive/config/raise_options {key:options,number:7}
#			switch:competitive/config/lower_size {key:size,number:5}
#			switch:competitive/config/lower_size {key:size,number:4}
#			switch:competitive/config/lower_size {key:size,number:3}
#			switch:competitive/config/lower_size {key:size,number:2}
#			switch:competitive/config/lower_size {key:size,number:1}
#			switch:competitive/config/raise_size {key:size,number:2}
#			switch:competitive/config/raise_size {key:size,number:3}
#			switch:competitive/config/raise_size {key:size,number:4}
#			switch:competitive/config/raise_size {key:size,number:5}
#			switch:competitive/config/raise_size {key:size,number:6}
#
# @args		key (unknown)
#			number (int)
#

$data modify storage switch:competitive config.settings.$(key) set value $(number)
function switch:competitive/config/read
execute if score #state switch.competitive matches 1 run function switch:competitive/banners/update
execute if score #state switch.competitive matches 1 as @a[tag=!detached] run function switch:competitive/banners/give
function switch:competitive/dialog/settings/main

