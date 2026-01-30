-- name: [CS] Neonbite
-- description: Pookie furry :3c

local TEXT_MOD_NAME = "[CS] Neonbite"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

local E_MODEL_NEONB = smlua_model_util_get_id("neonbite_geo")
local TEX_ICON_NB = get_texture_info("neonbite_icon")
local GRAFFITI_NEONB = get_texture_info("neon_graffiti")

PALETTE_NEONB = {
    [PANTS]  = "FF82B6",
    [SHIRT]  = "9C7FB4",
    [GLOVES] = "3E2556",
    [SHOES]  = "120D15",
    [HAIR]   = "C2BEDE",
    [SKIN]   = "6F5B81",
    [CAP]    = "FF4DAD",
	[EMBLEM] = "44E6FF"
}

_G.charSelect.character_add_palette_preset(E_MODEL_NEONB, PALETTE_NEONB)

anims = {
[charSelect.CS_ANIM_MENU] = 'NEON_MENU_ANIM'
}


CHAR_NEONB = _G.charSelect.character_add(
    "Neonbite", -- Character Name
    "Pookie furry :3c", -- Description
    "Honi ;3, Tlits", -- Credits
    "6D35CF",           -- Menu Color
    E_MODEL_NEONB,       -- Character Model
    CT_MARIO,           -- Override Character
    TEX_ICON_NB, -- Life Icon
    1.5,                  -- Camera Scale
    0                   -- Vertical Offset
)

if anims then charSelect.character_add_animations(E_MODEL_NEONB, anims) end
charSelect.character_add_graffiti(CHAR_NEONB, GRAFFITI_NEONB)