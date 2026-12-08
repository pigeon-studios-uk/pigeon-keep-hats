<div align="center">
  <img src=".github/banner.png" alt="Pigeon Keep Hats" width="100%" />

  <h1>Pigeon Keep Hats</h1>

  <p><strong>Stops hats, helmets and glasses getting knocked off when a player is punched or pushed.</strong></p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-keep-hats/releases/latest"><img src="https://img.shields.io/github/v/release/pigeon-studios-uk/pigeon-keep-hats?label=release&color=2ea043" alt="Latest release" /></a>
    <a href="LICENSE.md"><img src="https://img.shields.io/badge/licence-Pigeon%20Studios%20Free-6f42c1" alt="Licence: Pigeon Studios Free Licence" /></a>
    <a href="https://discord.gg/2NFVWEUmDF"><img src="https://img.shields.io/badge/support-Discord-5865F2?logo=discord&logoColor=white" alt="Discord support" /></a>
    <img src="https://img.shields.io/badge/FiveM-resource-F40552" alt="FiveM resource" />
  </p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-keep-hats/releases/latest"><strong>Download</strong></a> ·
    <a href="https://pigeonstudios.co.uk/free/pigeon-keep-hats/">Website</a> ·
    <a href="#installation">Install</a> ·
    <a href="#configuration">Configure</a> ·
    <a href="CHANGELOG.md">Changelog</a> ·
    <a href="https://discord.gg/2NFVWEUmDF">Support</a>
  </p>
</div>

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Updating](#updating)
- [Configuration](#configuration)
- [How it works](#how-it-works)
- [Update checker](#update-checker)
- [Performance](#performance)
- [Security](#security)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Support](#support)
- [Contributing](#contributing)
- [Licence](#licence)
- [Credits](#credits)

## Overview

Pigeon Keep Hats is a free resource by [Pigeon Studios](https://pigeonstudios.co.uk) that keeps players' hats, helmets and glasses on. In GTA, a punch or a push can knock them off and leave them on the floor. On roleplay servers, where an outfit can be part of a character or a uniform, players end up picking up their hat after every scuffle, or losing a costume piece they can't get back without changing clothes.

With this resource, whatever a player wears on their head and face stays there.

## Features

- **Props stay on.** Hats, helmets, caps and glasses aren't knocked off by punches or pushes.
- **Every player.** Applied to each player's own character, so it covers everyone on the server.
- **Survives respawns and model changes.** Applied again straight away when a player respawns, and every second in case their character changes some other way.
- **Undoes itself.** Stopping the resource lets props fall off again.
- **Standalone.** No framework or other resources needed.

## Requirements

| Requirement | Version | Notes |
|---|---|---|
| FXServer | A [recommended artifact](https://runtime.fivem.net/artifacts/) | |

**Frameworks:** none needed. It works the same on standalone servers, ESX Legacy, QBCore, Qbox and ox_core.

## Installation

1. **Download** `pigeon-keep-hats.zip` from the [latest release](https://github.com/pigeon-studios-uk/pigeon-keep-hats/releases/latest). Don't use the green **Code** button; release zips are the tested builds.
2. **Extract** it into your server's `resources` folder. The folder must be called `pigeon-keep-hats`.
3. **Start it** by adding this to `server.cfg`:

   ```cfg
   ensure pigeon-keep-hats
   ```

4. **Configure** it in `configuration/config.lua` if you want to change anything. The defaults work as they are.
5. **Restart** your server. The console shows one line from the update checker:

   ```text
   [Pigeon Studios] Pigeon Keep Hats v1.0.0 is up to date.
   ```

## Updating

1. Read the [changelog](CHANGELOG.md) for every version between yours and the latest, especially any **Upgrade notes**.
2. Back up your `configuration/` folder.
3. Replace the `pigeon-keep-hats` folder with the new release.
4. Copy your changed settings into the new `configuration/config.lua`. Don't copy the old file over the new one; new versions can add settings.
5. Restart the resource.

## Configuration

All settings are in `configuration/config.lua`, each explained by a comment next to it.

| Setting | Default | What it does |
|---|---|---|
| `Config.ReapplySeconds` | `1.0` | How often the setting is applied again, for characters that change without a respawn |

## How it works

GTA has a per-character setting for whether props, the hats, helmets and glasses a character wears, can be knocked off when they're hit or pushed. The resource turns it off for each player's own character with `SetPedCanLosePropsOnDamage`, and changes no other setting.

A character's settings reset when the character is replaced, which happens when a player respawns, changes model or has their appearance reset by some clothing resources. The setting is applied again straight away on respawn, and every `Config.ReapplySeconds` for anything else.

## Update checker

When it starts, Pigeon Keep Hats checks our public [version registry](https://github.com/pigeon-studios-uk/pigeon-versions) once and prints one line in the server console saying whether it's up to date. If there's an update, it shows what's new and where to get it. The check is a single request to GitHub and sends nothing about your server or players.

Control it for every Pigeon Studios resource at once in `server.cfg`:

```cfg
set pigeon_update_check "on"      # default: one line per resource
set pigeon_update_check "quiet"   # only when there's an update or a problem
set pigeon_update_check "off"     # never check
```

## Performance

It sets one setting once a second and does nothing else. Nothing runs every frame, and nothing runs on the server apart from the update check at start-up.

## Security

- It runs only in each player's own game and only changes that player's own character. Other players and NPCs are never touched.
- It has no commands, exports or network events, so there is nothing other players, other resources or the server can send it.
- The only network request is the update check at start-up, from the server to GitHub. It sends nothing about your server or players.
- It's a look setting, not a rule, so there's nothing for anyone to get around.

Found a problem? Please don't open a public issue. Use the **Report a vulnerability** button in this repository's **Security** tab, or follow our [Security Policy](https://github.com/pigeon-studios-uk/.github/blob/main/SECURITY.md).

## Troubleshooting

**Hats still come off.**
Check the resource is started and there are no errors in the F8 console. A clothing or animation resource that removes props itself, such as a "take off hat" command, isn't affected.

**The console says "isn't in the version registry" or "couldn't check for updates".**
Your server couldn't reach GitHub, or the check is blocked by a firewall. The resource works normally either way. Turn the check off with `set pigeon_update_check "off"`.

## FAQ

**Is it really free?**
Yes. Use it on as many servers as you like, including ones that take donations. You just can't reupload, resell or bundle it. See [Licence](#licence).

**Does it stop GTA putting helmets on players?**
No. For that, see [Pigeon No Auto Helmet](https://github.com/pigeon-studios-uk/pigeon-no-auto-helmet).

**Can players still take their hat off?**
Yes. Clothing menus and commands work as normal.

**Does it affect NPCs?**
No. Only players' own characters are changed.

## Support

Read [Troubleshooting](#troubleshooting) first, then ask in the support channels of our [Discord](https://discord.gg/2NFVWEUmDF). Please include your Pigeon Keep Hats version, FXServer artifact and any errors from the console. See [Getting help](https://github.com/pigeon-studios-uk/.github/blob/main/SUPPORT.md).

Found a bug? Open a [bug report](https://github.com/pigeon-studios-uk/pigeon-keep-hats/issues/new/choose).

## Contributing

Fixes, improvements and translations are welcome. Please read the [contributing guide](https://github.com/pigeon-studios-uk/.github/blob/main/CONTRIBUTING.md) first, and open a feature request before working on anything big.

## Licence

Pigeon Keep Hats is free to use under the **[Pigeon Studios Free Licence](LICENSE.md)**.

- ✅ Use it on any number of servers, including monetised ones
- ✅ Change it for your own servers
- ✅ Show it in videos and streams
- ❌ Don't reupload, share or mirror the files; link to this repository instead
- ❌ Don't sell it, bundle it in packs, or put it behind escrow
- ❌ Don't remove the credits

This summary isn't the licence; [LICENSE.md](LICENSE.md) is. Third-party notices are in [NOTICE.md](NOTICE.md).

## Credits

Made by [Pigeon Studios](https://pigeonstudios.co.uk).

<sub>Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive or Cfx.re.</sub>
