fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'pigeon-keep-hats'
author 'Pigeon Studios'
description 'Stops hats, helmets and glasses getting knocked off when a player is punched or pushed.'
version '0.1.0'
repository 'https://github.com/pigeon-studios-uk/pigeon-keep-hats'

-- Pigeon Studios version registry entry, read by server/version_check.lua.
pigeon_slug 'pigeon-keep-hats'

client_scripts {
    'configuration/config.lua',
    'client/main.lua',
}

server_scripts {
    'server/version_check.lua',
}
