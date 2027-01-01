
#> mgs:v5.9.1/multiplayer/begin_prep
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/multiplayer/preload_complete
#			mgs:v5.9.1/multiplayer/host/begin
#

function mgs:v5.9.1/multiplayer/prep_freeze

# Everyone, so classes can change during prep.
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.9.1/multiplayer/select_class

# Prep lasts 10 s.
schedule function mgs:v5.9.1/multiplayer/end_prep 200t
scoreboard players set #mp_prep mgs.data 10
function mgs:v5.9.1/multiplayer/countdown

tellraw @a[scores={mgs.mp.in_game=1..}] ["","⚔ ",[{"text":"","color":"gold","bold":true},{"translate":"mgs.preparing","fallback":"Preparing"},"! "],{"translate":"mgs.choose_your_class_game_starts_in_10_seconds","fallback":"Choose your class! Game starts in 10 seconds!","color":"yellow"}]

