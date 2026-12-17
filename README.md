<div align="center">

# 🏈 KD-Tackle

**Sprint at someone and take them down.**

Chasing a suspect on foot? Get close, press **G** and throw yourself at them. Both of you hit the ground, but they stay down longer. Miss, and you eat the pavement alone.

![FiveM](https://img.shields.io/badge/FiveM-cerulean-f40552?style=flat-square)
![Lua](https://img.shields.io/badge/Lua-5.4-2C2D72?style=flat-square&logo=lua)
![Standalone](https://img.shields.io/badge/standalone-no%20dependencies-1e1e1e?style=flat-square)
![QBox](https://img.shields.io/badge/QBox-works-6c5ce7?style=flat-square)
![QBCore](https://img.shields.io/badge/QBCore-works-d63031?style=flat-square)
![ESX](https://img.shields.io/badge/ESX-works-0984e3?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-green?style=flat-square)

<img src="docs/images/banner.png" alt="KD-Tackle" width="820">

</div>

---

## ✨ Features

- **Sprint + G** tackles the closest player in front of you. Only players in a cone in front of you count, never someone behind you.
- **Synced takedown.** The tackle animation plays on both players, then both ragdoll. The target stays down longer than you.
- **You can miss.** A configurable miss chance sends you to the ground alone, so it isn't a free win button.
- **Cooldown** so nobody can spam it in a crowd.
- **Job lock (optional).** Let only police tackle, for example. Reads the job from ESX, QBCore or Qbox.
- **Server-checked.** Distance, vehicles, cooldown, job and the miss roll are all decided on the server.
- **Players pick their own key** in ESC → Settings → Key Bindings → FiveM.
- **Danish and English** included. **0.00 ms.** There is no loop at all; it only runs when you press the key.

---

## 🚀 Installation

1. Download the [latest release](../../releases/latest), extract it and rename the folder to `kd_tackle`.
2. Add `ensure kd_tackle` to your `server.cfg`.
3. Done. No items, no SQL.

---

## ⚙️ Configuration

```lua
Config.Key        = 'G'
Config.Range      = 2.2      -- metres in front of you
Config.MustSprint = true
Config.Cooldown   = 10       -- seconds
Config.MissChance = 0.20     -- 0.0 = never miss
Config.TargetDown = 4500     -- ms on the ground for the target
Config.TackerDown = 1800     -- ms for the tackler
Config.Jobs       = {}       -- e.g. { police = true } (empty = everyone)
```

---

## 📝 License

[MIT](LICENSE). Use it, change it, ship it. Credit is appreciated but not required.

<div align="center">

If you like it, a ⭐ on GitHub is much appreciated!

<sub>Made by <a href="https://komadev.dk">Koma Development</a> · <a href="https://discord.gg/komadev">discord.gg/komadev</a></sub>

</div>

## What's new in 1.0.1

- Built-in update check: the server console and admins are told when a new version is out
