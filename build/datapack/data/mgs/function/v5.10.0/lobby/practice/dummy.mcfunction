
#> mgs:v5.10.0/lobby/practice/dummy
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -51.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -45.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -39.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -33.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -27.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -21.5 69 7.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -48.5 69 12.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -42.5 69 12.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -36.5 69 12.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -30.5 69 12.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -24.5 69 12.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -52.5 71 20.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -41.5 71 20.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -31.5 71 20.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -20.5 71 20.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -52.5 73 32.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -44.5 73 32.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -36.5 73 32.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -28.5 73 32.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -20.5 73 32.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -52.5 77 47.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -41.5 77 47.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -31.5 77 47.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -20.5 77 47.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -51.5 81 62.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -45.5 81 62.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -39.5 81 62.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -33.5 81 62.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -27.5 81 62.5 ]
#			mgs:v5.10.0/lobby/practice/spawn [ positioned -21.5 81 62.5 ]
#

scoreboard players operation #skin mgs.data %= #registered mgs.data
execute store result storage mgs:temp range.index int 1 run scoreboard players get #skin mgs.data
scoreboard players add #skin mgs.data 1
data merge entity @s {hide_description:true,immovable:true,Silent:true,NoGravity:true,Invulnerable:true,Rotation:[180f,0f],Tags:["mgs.dummy","mgs.range"]}
function mgs:v5.10.0/lobby/practice/skin with storage mgs:temp range

