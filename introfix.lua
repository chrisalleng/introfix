-- SPDX-License-Identifier: GPL-3.0-only

addon.name = 'introfix'
addon.author = 'Brunas'
addon.desc = 'Picks random intro scenes, instead of always North Gustaberg'
addon.version = '1.0'

require('common')
local ffi = require('ffi')

ffi.cdef[[uint32_t GetTickCount(void);]]

-- Client seeds this random stream with the constant 0x1105 during startup.
-- The main menu later consumes it for selecting a background scene.
local SEEDER_PATTERN =
    '8B4C2404BA????????568BC183C204250000FFFF8942FC8D0489C1E0082BC1'

ashita.events.register('load', 'introfix_load', function()
    local address = ashita.memory.find(0, 0, SEEDER_PATTERN, 0, 0)
    if not address or address == 0 then
        error('[introfix] retail random seeder not found')
    end

    ffi.cast('void (__cdecl*)(uint32_t)', address)(ffi.C.GetTickCount())
end)
