""" The skeleton every submenu of the editor pours its buttons into. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import TRIG_HUB
from .shared import points_component


# Functions
def write_editor_dialog_base() -> None:
	ns: str = Mem.ctx.project_id

	## Title and hint are whole components in single-quoted SNBT, so auto.lang_file still translates them.
	write_versioned_function("multiplayer/editor/submenu_base", f"""$data modify storage {ns}:temp dialog set value {{\
type:"minecraft:multi_action",\
title:$(title),\
body:[{{type:"minecraft:plain_message",contents:{points_component(ns)}}},{{type:"minecraft:plain_message",width:300,contents:$(hint)}}],\
actions:[],\
columns:$(columns),\
pause:false,after_action:"none",\
exit_action:{{label:{{text:"Back"}},action:{{type:"run_command",command:"/trigger {ns}.player.config set {TRIG_HUB}"}}}}\
}}
""")

