
#> mgs:v5.8.2/multiplayer/build_sidebar
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/multiplayer/gamemodes/ffa/sidebar with storage mgs:temp sidebar
#			mgs:v5.8.2/multiplayer/gamemodes/tdm/sidebar with storage mgs:temp sidebar
#			mgs:v5.8.2/multiplayer/gamemodes/dom/sidebar with storage mgs:temp sidebar
#			mgs:v5.8.2/multiplayer/gamemodes/hp/sidebar with storage mgs:temp sidebar
#			mgs:v5.8.2/multiplayer/gamemodes/snd/sidebar with storage mgs:temp sidebar
#			mgs:v5.8.2/multiplayer/gamemodes/demo/sidebar with storage mgs:temp sidebar
#
# @args		title (compound)
#			rows (unknown)
#

scoreboard players reset * mgs.sidebar
$function #bs.sidebar:create {objective:"mgs.sidebar",display_name:$(title),contents:$(rows)}
scoreboard objectives setdisplay sidebar.team.red mgs.sidebar
scoreboard objectives setdisplay sidebar.team.blue mgs.sidebar
scoreboard objectives setdisplay sidebar.team.gold mgs.sidebar

