
#> mgs:v5.10.0/multiplayer/check_team_win
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/tdm/on_kill
#			mgs:v5.10.0/multiplayer/gamemodes/dom/score_tick
#			mgs:v5.10.0/multiplayer/gamemodes/dom/on_kill
#			mgs:v5.10.0/multiplayer/gamemodes/hp/score_tick
#			mgs:v5.10.0/multiplayer/gamemodes/hp/on_kill
#

execute store result score #score_limit mgs.data run data get storage mgs:multiplayer game.score_limit
# A Domination score tick can take both teams over the limit: level there, the match goes on until one leads.
execute if score #red mgs.mp.team >= #score_limit mgs.data if score #red mgs.mp.team > #blue mgs.mp.team run return run function mgs:v5.10.0/multiplayer/team_wins {team:"Red"}
execute if score #blue mgs.mp.team >= #score_limit mgs.data if score #blue mgs.mp.team > #red mgs.mp.team run function mgs:v5.10.0/multiplayer/team_wins {team:"Blue"}

