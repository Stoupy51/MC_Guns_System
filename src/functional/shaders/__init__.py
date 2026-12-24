""" Screen post-processing, hosted entirely on `/posteffect`.

Every effect is a per-player id the datapack applies and removes.
The server cannot pass a value to a shader, so each discrete state gets its own id with its parameters baked into the JSON.
Each chain times itself from the activation edge, with `timed_post_effect` of StewBeet.

One core shader is overridden, `integrate_depth` (see flash): should it stop applying, the muzzle spark draws over the gun instead of behind it.
The pack depends neither on the particle pipeline nor on Fabulous graphics.
Iris shaderpacks compose with all of it, since post effects run after the level is finished.

Known limits:
- The muzzle spark also draws in third person, and over the gun under Iris: no post effect sees the camera perspective, nor the hand depth under Iris.
- Re-aiming during the zoom fade-out restarts the ramp from zero, since each direction is its own id with its own clock.
- A crosshair ramp starts from the previous transition's end, so changing movement state mid-ramp jumps.
- Each id compiles on first use, so each of the 36 crosshair variants can stutter once.
"""
# Imports
from beet import FragmentShader
from stewbeet import POST_SHADER_HEADER, Mem, timed_post_effect, write_load_file, write_tick_file, write_versioned_function

from . import crosshair, flash, hit_direction, hurt, zoom

# Constants
FX_SCORES: list[str] = [
	"flash_id", "flash_slot", "flash_off",
	"zoom_fx", "zoom_fx_off",
	"cross_from", "cross_to",
	"hurt_fx", "hurt_from", "hurt_pending", "hurt_fall_until", "hurt_out_until",
	"hit_dir_sector", "hit_dir_slot", "hit_dir_off",
]
""" Which post effect each player currently has, mirrored as scores so ids can be taken off again. """

DEBUG_FSH: str = POST_SHADER_HEADER + """
#include <minecraft:globals.glsl>
#include <mgs:clock.glsl>

uniform sampler2D ClockSampler;
uniform sampler2D InSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    fragColor = texture(InSampler, texCoord);
    vec4 clock = texture(ClockSampler, vec2(0.5));

    // Bottom strip (texCoord.y grows upward): red if the clock never armed, green while running, blue once settled.
    // Its width is the elapsed time, one tenth of the screen per tick, so a stuck clock is obvious at a glance.
    if (texCoord.y < 0.03) {
        float ticks = clock_elapsed(clock, GameTime);
        fragColor = clock.a < 0.25 ? vec4(1.0, 0.0, 0.0, 1.0) : clock.a > 0.75 ? vec4(0.0, 0.0, 1.0, 1.0) : vec4(0.0, 1.0, 0.0, 1.0);
        if (texCoord.x > fract(ticks / 10.0)) fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}
"""
""" `/posteffect add @s mgs:debug_clock` checks the activation clock without launching a round. """

DEBUG_DEPTH_FSH: str = POST_SHADER_HEADER + """
uniform sampler2D ClockSampler;
uniform sampler2D InSampler;
uniform sampler2D DepthSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

// Magenta: exactly 1.0, the gun as marked by the integrate_depth override.
// Yellow: closer than a tenth of a block, where a shaderpack that squashes hand depth would put the gun.
// Blue: nothing written (sky). Grey: world distance, white near and black at 64 blocks.
void main() {
    float depth = texelFetch(DepthSampler, ivec2(texCoord * vec2(textureSize(InSampler, 0))), 0).r;
    float blocks = 0.05 / max(depth, 1.0e-6);
    vec3 shade = vec3(1.0 - clamp(blocks / 64.0, 0.0, 1.0));
    fragColor = vec4(depth >= 1.0 ? vec3(1.0, 0.0, 1.0) : depth <= 0.0 ? vec3(0.1, 0.2, 0.6) : blocks < 0.1 ? vec3(1.0, 1.0, 0.0) : shade, 1.0);
}
"""
""" `/posteffect add @s mgs:debug_depth` shows how the gun lands in the depth buffer, with and without a shaderpack. """


# Functions
def main() -> None:
	""" Register every post effect and the per-tick hooks that keep the applied ids in sync. """
	ns: str = Mem.ctx.project_id

	Mem.ctx.assets[ns].fragment_shaders["post/debug_clock"] = FragmentShader(DEBUG_FSH)
	timed_post_effect("debug_clock", f"{ns}:post/debug_clock", {})
	Mem.ctx.assets[ns].fragment_shaders["post/debug_depth"] = FragmentShader(DEBUG_DEPTH_FSH)
	timed_post_effect("debug_depth", f"{ns}:post/debug_depth", {}, inputs=[{"sampler_name": "Depth", "target": "minecraft:main", "use_depth_buffer": True}])

	flash.main()
	zoom.main()
	crosshair.main()
	hurt.main()
	hit_direction.main()
	write_lifecycle(ns)


def write_lifecycle(ns: str) -> None:
	""" Declare the mirror scores, hook the per-tick expiries, and provide the defensive reset. """
	version: str = Mem.ctx.project_version

	objectives: str = "\n".join(f"scoreboard objectives add {ns}.{score} dummy" for score in FX_SCORES)
	write_load_file(f"""
{objectives}
scoreboard objectives add {ns}.fx_deaths deathCount
scoreboard objectives add {ns}.fx_rejoins custom:leave_game
scoreboard players set #fx_sweep_period {ns}.data 40
""")

	# Post effects live in player NBT, so a round that ends badly would leave someone scoped for good.
	# Every game start and stop runs this. `posteffect clear` would also take off the ids another pack applied.
	remove_ids: str = "\n".join(f"posteffect remove @s {ns}:{effect_id}" for effect_id in Mem.ctx.assets[ns].post_effects)
	reset_scores: str = "\n".join(f"scoreboard players reset @s {ns}.{score}" for score in FX_SCORES)
	write_versioned_function("player/fx_reset", f"""
scoreboard players set #hurt_was {ns}.data 0
execute if score @s {ns}.hurt_fx matches 1.. run scoreboard players operation #hurt_was {ns}.data = @s {ns}.hurt_fx
{remove_ids}
{reset_scores}

# The red overlay fades out instead of vanishing
execute if score #hurt_was {ns}.data matches 1.. run function {ns}:v{version}/player/hurt_fade_out
""")

	# The server copies the effect list onto the respawned player, so leaving it would stack a second crosshair on the next apply.
	# Clearing on death and on rejoin puts the list and the mirror scores back in step; the crosshair and hurt watchers re-apply on their next tick.
	write_versioned_function("player/fx_after_death", f"""
function {ns}:v{version}/player/fx_reset
scoreboard players set @s {ns}.fx_deaths 0
""")
	write_versioned_function("player/fx_after_rejoin", f"""
function {ns}:v{version}/player/fx_reset
scoreboard players set @s {ns}.fx_rejoins 0
""")

	# A /reload also repairs a player stuck by an older version of these rules.
	write_load_file(f"execute as @a run function {ns}:v{version}/player/fx_reset\n")

	# Phase of the periodic sweep that takes off any overlay id the mirror scores do not know about.
	write_tick_file(f"""
scoreboard players operation #fx_sweep {ns}.data = #total_tick {ns}.data
scoreboard players operation #fx_sweep {ns}.data %= #fx_sweep_period {ns}.data
""")

	write_versioned_function("player/tick", f"""
# A respawn or a rejoin can leave the effect list and the mirror scores out of step
execute if score @s {ns}.fx_deaths matches 1.. run function {ns}:v{version}/player/fx_after_death
execute if score @s {ns}.fx_rejoins matches 1.. run function {ns}:v{version}/player/fx_after_rejoin

# Shader ids that expire on their own: the muzzle flash burst, the hit arc and the zoom and hurt fade-outs
execute if score @s {ns}.flash_off <= #total_tick {ns}.data run function {ns}:v{version}/player/flash_tick
execute if score @s {ns}.hit_dir_off <= #total_tick {ns}.data run function {ns}:v{version}/player/hit_dir_expire
execute if score @s {ns}.zoom_fx matches ..-1 run function {ns}:v{version}/zoom/fx_tick
execute if score @s {ns}.hurt_out_until <= #total_tick {ns}.data run function {ns}:v{version}/player/hurt_out_clear

# Low-health overlay. Outside a game it resolves to no tier, which is also how it comes back off.
execute if score #any_game_active {ns}.data matches 1 run function {ns}:v{version}/player/hurt_tick
execute unless score #any_game_active {ns}.data matches 1 if score @s {ns}.hurt_fx matches 1.. run function {ns}:v{version}/player/hurt_tick
""")

