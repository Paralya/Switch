
#> switch:competitive/stalls/groups/take
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/groups/build {group:1}
#			switch:competitive/stalls/groups/build {group:2}
#			switch:competitive/stalls/groups/build {group:3}
#			switch:competitive/stalls/groups/build {group:4}
#			switch:competitive/stalls/groups/build {group:5}
#			switch:competitive/stalls/groups/build {group:6}
#			switch:competitive/stalls/groups/build {group:7}
#			switch:competitive/stalls/groups/build {group:8}
#			switch:competitive/stalls/groups/build {group:9}
#			switch:competitive/stalls/groups/build {group:10}
#			switch:competitive/stalls/groups/build {group:11}
#			switch:competitive/stalls/groups/build {group:12}
#			switch:competitive/stalls/groups/build {group:13}
#			switch:competitive/stalls/groups/build {group:14}
#			switch:competitive/stalls/groups/build {group:15}
#			switch:competitive/stalls/groups/build {group:16}
#			switch:competitive/stalls/groups/build {group:17}
#			switch:competitive/stalls/groups/build {group:18}
#			switch:competitive/stalls/groups/build {group:19}
#			switch:competitive/stalls/groups/build {group:20}
#			switch:competitive/stalls/groups/build {group:21}
#			switch:competitive/stalls/groups/build {group:22}
#			switch:competitive/stalls/groups/build {group:23}
#			switch:competitive/stalls/groups/build {group:24}
#
# @args		group (int)
#

$data modify storage switch:competitive temp.left append from storage switch:competitive groups.$(group)

