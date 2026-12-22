
#> switch:competitive/board/draw_8
#
# @executed	in switch:competitive
#
# @within	switch:competitive/board/build [ in switch:competitive ]
#

execute if data storage switch:competitive temp.rows[0] positioned -8.500 112.550 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[0]
execute if data storage switch:competitive temp.rows[1] positioned -8.500 111.520 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[1]
execute if data storage switch:competitive temp.rows[2] positioned -8.500 110.490 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[2]
execute if data storage switch:competitive temp.rows[3] positioned -8.500 109.460 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[3]
execute if data storage switch:competitive temp.rows[4] positioned -8.500 108.430 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[4]
execute if data storage switch:competitive temp.rows[5] positioned -8.500 107.400 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[5]
execute if data storage switch:competitive temp.rows[6] positioned -8.500 106.370 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[6]
execute if data storage switch:competitive temp.rows[7] positioned -8.500 105.340 -35.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[7]
schedule function switch:competitive/board/grow_8 5t replace

