-- lvim-winmove: :checkhealth lvim-winmove.
-- Reports the API the move engine depends on (win_splitmove), the lvim-utils base (focus tint),
-- lvim-winpick (swap targeting), and the OPTIONAL lvim-hud integration (the mode title).
-- Read-only.
--
---@module "lvim-winmove.health"

local M = {}

--- Entry point for `:checkhealth lvim-winmove`.
---@return nil
function M.check()
    local health = vim.health
    health.start("lvim-winmove")

    -- win_splitmove drives every directional move; it is core Vim, but verify it is callable.
    if vim.fn.exists("*win_splitmove") == 1 then
        health.ok("win_splitmove() available (directional moves)")
    else
        health.error("win_splitmove() missing — directional moves cannot relocate windows")
    end

    if pcall(require, "lvim-utils.colors") then
        health.ok("lvim-utils found (focus tint)")
    else
        health.error("lvim-utils not found — required (focus tint); the plugin cannot load")
    end

    if pcall(require, "lvim-winpick") then
        health.ok("lvim-winpick found (swap picks a target window)")
    else
        health.error("lvim-winpick not found — required (swap target picking); the plugin cannot load")
    end

    if pcall(require, "lvim-hud.overlay") then
        health.ok("lvim-hud found (WIN MOVE statusline title)")
    else
        health.info("lvim-hud not found (optional) — the move-mode statusline title is skipped")
    end

    health.info("move mode reads keys via getcharstr; the quit keys (q/<Esc>/<CR>) leave it")
end

return M
