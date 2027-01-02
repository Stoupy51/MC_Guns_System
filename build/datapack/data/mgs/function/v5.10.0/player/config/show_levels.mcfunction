
#> mgs:v5.10.0/player/config/show_levels
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/menu with storage mgs:temp _levels
#
# @args		mp (unknown)
#			zb (unknown)
#

$data modify storage mgs:temp dialog.body set value [{type:"minecraft:plain_message",contents:["","⚔  ",{translate:"mgs.multiplayer",fallback:"Multiplayer",color:"gray"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.multiplayer",fallback:"Multiplayer",color:"gray"}]},{text:"*.",font:"mgs:blanks"},{translate:"mgs.level",fallback:"level",color:"gold"},{text:"*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(mp)",color:"gold"}]},{text:"$(mp)",color:"gold"},"\n","🧟  ",{translate:"mgs.zombies",fallback:"Zombies",color:"gray"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.zombies",fallback:"Zombies",color:"gray"}]},{text:"*.",font:"mgs:blanks"},{translate:"mgs.level",fallback:"level",color:"gold"},{text:"*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(zb)",color:"gold"}]},{text:"$(zb)",color:"gold"}]}]

