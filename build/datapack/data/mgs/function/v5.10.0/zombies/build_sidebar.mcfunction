
#> mgs:v5.10.0/zombies/build_sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/refresh_sidebar with storage mgs:temp
#
# @args		zb_sb (unknown)
#

scoreboard players reset * mgs.zb_sidebar
$function #bs.sidebar:create {objective:"mgs.zb_sidebar",display_name:{translate:"mgs.zombies",fallback:"Zombies",color:"dark_green",bold:true},contents:$(zb_sb)}

