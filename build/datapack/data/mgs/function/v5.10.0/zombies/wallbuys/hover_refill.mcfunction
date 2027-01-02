
#> mgs:v5.10.0/zombies/wallbuys/hover_refill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/hover_lethal
#			mgs:v5.10.0/zombies/wallbuys/hover_tactical
#

scoreboard players operation #wb_price mgs.data = #wb_rfprice mgs.data
data modify storage mgs:temp _wb_price_suffix set value " (Refill)"
function mgs:v5.10.0/zombies/wallbuys/render_hover

