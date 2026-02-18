fx_version 'cerulean'
game 'gta5'

author 'buble'
description 'Adornment Management System'
version '1.0.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/css/style.css',
    'html/js/main.js'
}

client_scripts {
    '@vrp/client/Tunnel.lua',
    '@vrp/client/Proxy.lua',
    '@vrp/lib/Enumerator.lua',
    'config.lua',
    'client/kvp.lua',
    'client/attachment.lua',
    'client/chair.lua',
    'client/effects.lua',
    'client/main.lua'
}

server_scripts {
    '@vrp/lib/utils.lua',
    'config.lua',
    'server/main.lua'
}
