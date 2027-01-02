
#> mgs:v5.10.0/zombies/revive/stay_down
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/bleed_out
#			mgs:v5.10.0/zombies/revive/body_lost
#

scoreboard players add @s mgs.st.zb.deaths 1
scoreboard players set @s mgs.zb.downed 0
scoreboard players set @s mgs.zb.revive_p 0
tag @s remove mgs.downed_spectator

# Id-matched: two players downed together can be each other's nearest mannequin.
scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id

# Tombstone: snapshot the inventory while it is intact.
function mgs:v5.10.0/zombies/perks/tombstone_on_bleed_out

execute if entity @s[tag=mgs.ww_active] run function mgs:v5.10.0/zombies/whos_who/forfeit
function mgs:v5.10.0/zombies/revive/hide_body

# Full spectator until the next round.
ride @s dismount
gamemode spectator @s

spectate @r[scores={mgs.zb.in_game=1,mgs.zb.downed=0},gamemode=!spectator] @s

