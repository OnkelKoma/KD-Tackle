fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'kd_tackle'
author 'Koma Development · komadev.dk'
description 'KD-Tackle: sprint at someone and take them down. Synced, server-checked, standalone, 0.00 ms idle.'
version '1.0.1'
distribution 'free' -- free (MIT, GitHub) | paid (Tebex) | koma-club (Koma Club only, never on GitHub)

shared_scripts {
    'config.lua',
    'shared/locale.lua',
    'locales/*.lua',
}

client_scripts {
    'client/main.lua',
    'client/version.lua',
}

server_scripts {
    'server/main.lua',
    'server/version.lua',
}
