
#> mgs:v5.10.0/load/enumerate
#
# @within	#mgs:enumerate
#			mgs:v5.10.0/dialog/close_then
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #mgs.major load.status matches 5.. run scoreboard players set #mgs.patch load.status 0
execute unless score #mgs.major load.status matches 5.. run scoreboard players set #mgs.minor load.status 10
execute unless score #mgs.major load.status matches 5.. run scoreboard players set #mgs.major load.status 5

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #mgs.major load.status matches 5 unless score #mgs.minor load.status matches 10.. run scoreboard players set #mgs.patch load.status 0
execute if score #mgs.major load.status matches 5 unless score #mgs.minor load.status matches 10.. run scoreboard players set #mgs.minor load.status 10

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #mgs.major load.status matches 5 if score #mgs.minor load.status matches 10 unless score #mgs.patch load.status matches 0.. run scoreboard players set #mgs.patch load.status 0

