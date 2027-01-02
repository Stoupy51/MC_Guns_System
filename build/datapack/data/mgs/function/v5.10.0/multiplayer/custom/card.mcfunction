
#> mgs:v5.10.0/multiplayer/custom/card
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/open
#			mgs:v5.10.0/multiplayer/custom/toggle_favorite
#			mgs:v5.10.0/multiplayer/custom/like
#			mgs:v5.10.0/multiplayer/custom/toggle_visibility
#			mgs:v5.10.0/multiplayer/custom/set_default
#

function mgs:v5.10.0/multiplayer/custom/find with storage mgs:temp _target
execute unless data storage mgs:temp _loadout run return fail
data modify storage mgs:temp _card set value {name:"",owner_name:"?",public:0b,likes:0,favorites_count:0,points_used:0,main_gun:"",main_gun_display:"",primary_mag_count:1,secondary_gun:"",secondary_gun_display:"None",secondary_mag_count:0,equip_slot1:"",equip_slot1_name:"None",equip_slot2:"",equip_slot2_name:"None",perks:[]}
data modify storage mgs:temp _card merge from storage mgs:temp _loadout
execute store result score #id4 mgs.data run data get storage mgs:temp _card.id
execute store result storage mgs:temp _id4 int 1 run scoreboard players add #id4 mgs.data 10000
data modify storage mgs:temp _card.id4 set string storage mgs:temp _id4 1
function mgs:v5.10.0/multiplayer/custom/read_reactions with storage mgs:temp _target
execute store result score #entry_owner mgs.data run data get storage mgs:temp _card.owner_pid

function mgs:v5.10.0/multiplayer/custom/card_base with storage mgs:temp _card
execute if data storage mgs:temp _card.perks[0] run data modify storage mgs:temp dialog.body[0].contents append value "\n"
execute if data storage mgs:temp _card{perks:["quick_reload"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.sleight_of_hand",fallback:"Sleight of Hand",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.sleight_of_hand",fallback:"Sleight of Hand",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["quick_swap"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.fast_hands",fallback:"Fast Hands",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.fast_hands",fallback:"Fast Hands",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["juggernaut"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.juggernaut",fallback:"Juggernaut",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.juggernaut",fallback:"Juggernaut",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["scavenger"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.scavenger",fallback:"Scavenger",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.scavenger",fallback:"Scavenger",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["flak_jacket"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.flak_jacket",fallback:"Flak Jacket",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.flak_jacket",fallback:"Flak Jacket",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["tracker"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.tracker",fallback:"Tracker",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.tracker",fallback:"Tracker",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["tactical_mask"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.tactical_mask",fallback:"Tactical Mask",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.tactical_mask",fallback:"Tactical Mask",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["overkill"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.overkill",fallback:"Overkill",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.overkill",fallback:"Overkill",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]
execute if data storage mgs:temp _card{perks:["quick_fix"]} run data modify storage mgs:temp dialog.body[0].contents append value ["\n",{text:"+",font:"mgs:blanks"},"⭐",{text:"!#*+",font:"mgs:blanks"},{translate:"mgs.quick_fix",fallback:"Quick Fix",color:"light_purple"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.quick_fix",fallback:"Quick Fix",color:"light_purple"}]},{text:"#*-/",font:"mgs:blanks"}]

execute if score #entry_owner mgs.data = @s mgs.mp.pid run function mgs:v5.10.0/multiplayer/custom/card_own_buttons with storage mgs:temp _card
execute unless score #entry_owner mgs.data = @s mgs.mp.pid run function mgs:v5.10.0/multiplayer/custom/card_buttons with storage mgs:temp _card
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

