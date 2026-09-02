-- Personal window rules.

-- Full opacity for terminals: Omarchy's default window opacity (0.985/0.96)
-- lets the desktop bleed through slightly, which combined with HDR's altered
-- black-level rendering on the external monitor made white-on-dark terminal
-- text low-contrast.
o.window({ tag = "terminal" }, { tag = "-default-opacity", opacity = "1 1" })

-- Force every window to 100% opacity, active or not. Overrides Omarchy's
-- default opacity (0.985/0.96) as well as any per-app opacity tweaks (e.g.
-- browsers) since this loads after all of them.
o.window(".*", { tag = "-default-opacity", opacity = "1 1" })

-- Keep Slack permanently on workspace 1, which is pinned to the internal
-- display (see looknfeel.lua). This way it's always visible regardless of
-- which workspace is active on the external monitor.
o.window("slack", { workspace = "1" })

-- Fix Zoom flickering
o.window("zoom", { float = true })
