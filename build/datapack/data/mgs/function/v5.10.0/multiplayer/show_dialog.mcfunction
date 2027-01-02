
#> mgs:v5.10.0/multiplayer/show_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/menu with storage mgs:temp
#			mgs:v5.10.0/players/list_multiplayer with storage mgs:temp
#			mgs:v5.10.0/players/list_zombies with storage mgs:temp
#			mgs:v5.10.0/players/list_missions with storage mgs:temp
#			mgs:v5.10.0/zombies/show_setup with storage mgs:temp
#			mgs:v5.10.0/zombies/map_select with storage mgs:temp
#			mgs:v5.10.0/zombies/passive_ability_menu with storage mgs:temp
#			mgs:v5.10.0/zombies/knife_camo/menu with storage mgs:temp
#			mgs:v5.10.0/zombies/mystery_box/pool/dialog_global with storage mgs:temp
#			mgs:v5.10.0/zombies/mystery_box/pool/dialog_map with storage mgs:temp
#			mgs:v5.10.0/zombies/save/save_menu with storage mgs:temp
#			mgs:v5.10.0/zombies/save/request with storage mgs:temp
#			mgs:v5.10.0/zombies/save/load_menu with storage mgs:temp
#			mgs:v5.10.0/zombies/save/delete_ask with storage mgs:temp
#			mgs:v5.10.0/multiplayer/select_class with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/hub with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_primary_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_secondary_pistol_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_secondary_overkill_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_full with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_no4 with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_1only with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_primary_camo_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_secondary_camo_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_equip1_camo_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_equip2_camo_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_knife_camo_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_secondary_mags_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_equip_slot1_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_equip_slot2_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/editor/show_perks_dialog with storage mgs:temp
#			mgs:v5.10.0/multiplayer/custom/card with storage mgs:temp
#			mgs:v5.10.0/multiplayer/marketplace/browse with storage mgs:temp
#			mgs:v5.10.0/multiplayer/marketplace/browse_fav_only with storage mgs:temp
#			mgs:v5.10.0/multiplayer/marketplace/browse_likes with storage mgs:temp
#			mgs:v5.10.0/multiplayer/my_loadouts/browse with storage mgs:temp
#			mgs:v5.10.0/multiplayer/my_loadouts/browse_fav_only with storage mgs:temp
#			mgs:v5.10.0/multiplayer/show_setup with storage mgs:temp
#			mgs:v5.10.0/multiplayer/map_select with storage mgs:temp
#			mgs:v5.10.0/missions/show_setup with storage mgs:temp
#			mgs:v5.10.0/missions/map_select with storage mgs:temp
#			mgs:v5.10.0/stats/menu/zb_dialog with storage mgs:temp
#			mgs:v5.10.0/stats/menu/mp_dialog with storage mgs:temp
#			mgs:v5.10.0/stats/menu/mi_dialog with storage mgs:temp
#			mgs:v5.10.0/stats/menu/players_list with storage mgs:temp
#			mgs:v5.10.0/stats/board/menu with storage mgs:temp
#			mgs:v5.10.0/stats/board/maps with storage mgs:temp
#			mgs:v5.10.0/stats/board/show with storage mgs:temp
#			mgs:v5.10.0/stats/admin/boards with storage mgs:temp
#			mgs:v5.10.0/maps/editor/show_menu with storage mgs:temp
#			mgs:v5.10.0/maps/editor/create/multiplayer with storage mgs:temp
#			mgs:v5.10.0/maps/editor/create/zombies with storage mgs:temp
#			mgs:v5.10.0/maps/editor/create/missions with storage mgs:temp
#			mgs:v5.10.0/maps/editor/map/settings with storage mgs:temp
#			mgs:v5.10.0/maps/editor/map/export with storage mgs:temp
#			mgs:v5.10.0/maps/editor/map/delete_confirm with storage mgs:temp
#			mgs:v5.10.0/maps/editor/invite with storage mgs:temp
#			mgs:v5.10.0/maps/editor/form/open/zombie_spawn with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#			mgs:v5.10.0/maps/editor/form/open/special_spawn with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#			mgs:v5.10.0/maps/editor/form/open/mystery_box_pos with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#			mgs:v5.10.0/maps/editor/form/open/wallbuy with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#			mgs:v5.10.0/maps/editor/form/open/perk_machine with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#			mgs:v5.10.0/maps/editor/form/open/trap with storage mgs:temp [ as @a[tag=mgs.ed_form_user] ]
#
# @args		dialog (unknown)
#

scoreboard players set #dialog_shown mgs.data 1
$dialog show @s $(dialog)

