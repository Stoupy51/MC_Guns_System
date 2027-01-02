
#> mgs:v5.10.0/multiplayer/custom/take_liked
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/next_most_liked with storage mgs:temp _sort
#
# @args		likes (unknown)
#

$data modify storage mgs:temp dialog.actions append from storage mgs:temp _rows[{likes:$(likes)}]
$data remove storage mgs:temp _rows[{likes:$(likes)}]

