
#> switch:competitive/stalls/refuse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/stalls/answer
#

title @s actionbar {nbt:"temp.notice.contents",storage:"switch:competitive",interpret:true}
data remove storage switch:competitive temp.notice
playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 0.5 0.7

