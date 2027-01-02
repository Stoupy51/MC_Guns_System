
#> mgs:v5.10.0/lobby/practice/spawn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:practice/targets
#

execute store result score #registered mgs.data run data get storage mgs:stats known
execute unless score #registered mgs.data matches 1.. run return 0
execute store result score #skin mgs.data run random value 0..2147483646
execute positioned -51.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -45.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -39.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -33.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -27.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -21.5 69 7.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -48.5 69 12.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -42.5 69 12.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -36.5 69 12.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -30.5 69 12.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -24.5 69 12.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -52.5 71 20.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -41.5 71 20.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -31.5 71 20.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -20.5 71 20.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -52.5 73 32.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -44.5 73 32.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -36.5 73 32.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -28.5 73 32.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -20.5 73 32.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -52.5 77 47.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -41.5 77 47.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -31.5 77 47.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -20.5 77 47.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -51.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -45.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -39.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -33.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -27.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
execute positioned -21.5 81 62.5 summon minecraft:mannequin run function mgs:v5.10.0/lobby/practice/dummy
summon text_display -42.5 72.25 7.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 5 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -30.5 72.25 7.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 5 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -47.5 71.5 12.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 10 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -25.5 71.5 12.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 10 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -49.5 73.35 20.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 18 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -23.5 73.35 20.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 18 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1.5f,0f,0f,0f,0f,1f]}
summon text_display -49.5 76.15 32.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 30 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[2.5f,0f,0f,0f,0f,2.5f,0f,0f,0f,0f,2.5f,0f,0f,0f,0f,1f]}
summon text_display -23.5 76.15 32.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 30 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[2.5f,0f,0f,0f,0f,2.5f,0f,0f,0f,0f,2.5f,0f,0f,0f,0f,1f]}
summon text_display -49.5 80.5 47.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 45 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[3.75f,0f,0f,0f,0f,3.75f,0f,0f,0f,0f,3.75f,0f,0f,0f,0f,1f]}
summon text_display -23.5 80.5 47.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 45 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[3.75f,0f,0f,0f,0f,3.75f,0f,0f,0f,0f,3.75f,0f,0f,0f,0f,1f]}
summon text_display -49.5 86.25 62.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 60 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[5.0f,0f,0f,0f,0f,5.0f,0f,0f,0f,0f,5.0f,0f,0f,0f,0f,1f]}
summon text_display -23.5 86.25 62.5 {Tags:["mgs.range"],billboard:"fixed",Rotation:[180f,0f],text:{text:" 60 m ",color:"yellow",bold:true},background:-268435456,shadow:true,view_range:2f,transformation:[5.0f,0f,0f,0f,0f,5.0f,0f,0f,0f,0f,5.0f,0f,0f,0f,0f,1f]}

