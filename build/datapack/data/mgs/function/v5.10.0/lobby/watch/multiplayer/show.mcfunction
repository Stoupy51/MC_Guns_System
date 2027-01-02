
#> mgs:v5.10.0/lobby/watch/multiplayer/show
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/watch/multiplayer/tick
#

data modify storage mgs:temp watch_bar set value ["",{selector:"@a[tag=mgs.watched,limit=1]"},"   ","⚔ ",{score:{name:"@a[tag=mgs.watched,limit=1]",objective:"mgs.mp.kills"},color:"white"},"  ☠ ",{score:{name:"@a[tag=mgs.watched,limit=1]",objective:"mgs.mp.deaths"},color:"white"},"   ❤ ",{score:{name:"@a[tag=mgs.watched,limit=1]",objective:"mgs.health"},color:"red"}]
execute if items entity @a[tag=mgs.watched,limit=1] weapon.mainhand *[custom_data~{mgs:{gun:true}}] run data modify storage mgs:temp watch_bar append value ["   ",{entity:"@a[tag=mgs.watched,limit=1]",nbt:'SelectedItem.components."minecraft:item_name"',interpret:true}," ",{score:{name:"@a[tag=mgs.watched,limit=1]",objective:"mgs.remaining_bullets"},color:"white"},{text:"/",color:"gray"},{score:{name:"@a[tag=mgs.watched,limit=1]",objective:"mgs.reserve_ammo"},color:"white"}]
execute store result score #watch_choice mgs.data if entity @a[tag=mgs.watch_seen]
execute if score #watch_choice mgs.data matches 2.. unless entity @s[tag=mgs.watch_knows_key] run data modify storage mgs:temp watch_bar append value ["     ",{keybind:"key.sneak",color:"yellow"},[{text:"  ",color:"gray"}, {translate:"mgs.next_player",fallback:"next player"}]]
title @s actionbar {"storage":"mgs:temp","nbt":"watch_bar","interpret":true}

