
#> mgs:v5.10.0/multiplayer/custom/card_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/card with storage mgs:temp _card
#
# @args		id4 (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["","▶ ",{translate:"mgs.use_this_loadout",fallback:"Use this loadout",color:"green",bold:true}],tooltip:{translate:"mgs.given_at_your_next_spawn",fallback:"Given at your next spawn"},action:{type:"run_command",command:"/trigger mgs.player.config set 1$(id4)"}}
$execute if score #is_fav mgs.data matches 1 run data modify storage mgs:temp dialog.actions append value {label:["","⭐ ",{translate:"mgs.favorite",fallback:"Favorite",color:"gold"}],tooltip:{translate:"mgs.click_to_take_it_out_of_your_favorites",fallback:"Click to take it out of your favorites"},action:{type:"run_command",command:"/trigger mgs.player.config set 2$(id4)"}}
$execute if score #is_fav mgs.data matches 0 run data modify storage mgs:temp dialog.actions append value {label:{translate:"mgs.add_to_favorites",fallback:"Add to favorites"},tooltip:{translate:"mgs.your_favorites_come_first_in_the_lists",fallback:"Your favorites come first in the lists"},action:{type:"run_command",command:"/trigger mgs.player.config set 2$(id4)"}}
$execute if score #is_liked mgs.data matches 1 run data modify storage mgs:temp dialog.actions append value {label:["",[{text:"♥ ",color:"red"}, {translate:"mgs.liked",fallback:"Liked"}]],tooltip:{translate:"mgs.click_to_take_your_like_back",fallback:"Click to take your like back"},action:{type:"run_command",command:"/trigger mgs.player.config set 3$(id4)"}}
$execute if score #is_liked mgs.data matches 0 run data modify storage mgs:temp dialog.actions append value {label:{translate:"mgs.like",fallback:"Like"},tooltip:{translate:"mgs.tell_its_author_you_like_it",fallback:"Tell its author you like it"},action:{type:"run_command",command:"/trigger mgs.player.config set 3$(id4)"}}

