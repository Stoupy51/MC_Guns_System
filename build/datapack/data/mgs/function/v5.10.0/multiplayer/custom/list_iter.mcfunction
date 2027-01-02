
#> mgs:v5.10.0/multiplayer/custom/list_iter
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/list_rows
#			mgs:v5.10.0/multiplayer/custom/list_iter
#

data modify storage mgs:temp _card set value {name:"",owner_name:"?",public:0b,likes:0,favorites_count:0,points_used:0,main_gun:"",main_gun_display:"",primary_mag_count:1,secondary_gun:"",secondary_gun_display:"None",secondary_mag_count:0,equip_slot1:"",equip_slot1_name:"None",equip_slot2:"",equip_slot2_name:"None",perks:[]}
data modify storage mgs:temp _card merge from storage mgs:temp _iter[0]
data remove storage mgs:temp _iter[0]
function mgs:v5.10.0/multiplayer/custom/list_row
execute if data storage mgs:temp _iter[0] run function mgs:v5.10.0/multiplayer/custom/list_iter

