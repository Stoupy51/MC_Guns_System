
#> mgs:v5.10.0/shared/run_start_command
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/run_start_commands_iter with storage mgs:temp _start_cmd
#			mgs:v5.10.0/shared/maps/call_script_at_base with storage mgs:temp _base
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			command (unknown)
#

$execute positioned $(x) $(y) $(z) run $(command)

