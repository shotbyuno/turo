# Turo

A FiveM `/turo` command that dispatches an NPC-driven rental car to your location. Fully configurable, works with **ESX** or **QBCore**.

Inspired by the Turo car-sharing service — the driver shows up, drops the car off, and wanders away, leaving the vehicle for the player.

## Features

- `/turo` command to summon an NPC-driven rental car
- Works with **ESX** *or* **QBCore** (switch via config)
- Configurable vehicle model, driver ped, spawn distance, wait time
- Configurable price and payment account (cash / bank / black money)
- Command cooldown
- Optional Discord webhook logging of every call
- Optional auto-cleanup of the vehicle after the player exits
- Map blip that tracks the driver on the way in, and is removed on arrival

## Requirements

One of:

- [es_extended](https://github.com/esx-framework/esx_core) (ESX)
- [qb-core](https://github.com/qbcore-framework/qb-core) (QBCore)

## Installation

1. Download or clone this repository into your server's `resources/` directory:
   ```bash
   cd resources/
   git clone https://github.com/YOUR-USERNAME/turo.git
   ```
2. Add it to your `server.cfg`:
   ```
   ensure turo
   ```
3. Open `Config.lua` and set `Config.USEESX` to match your framework (`true` for ESX, `false` for QBCore).
4. (Optional) Open `server/Server.lua` and replace `WEBHOOK` with your Discord webhook URL if you want logging.
5. Restart your server.

## Commands

| Command  | Description                                       |
|----------|---------------------------------------------------|
| `/turo`  | Call a Turo to your location (name is configurable) |

## Configuration

All settings live in `Config.lua`. Highlights:

| Key                       | Default         | Purpose                                                           |
|---------------------------|-----------------|-------------------------------------------------------------------|
| `Config.USEESX`           | `false`         | `true` for ESX, `false` for QBCore                                |
| `Config.CarSpawnName`     | `` `superd` ``  | Vehicle spawn name                                                |
| `Config.NPCModel`         | `a_m_y_stlat_01`| Driver ped model                                                  |
| `Config.MaxDistance`      | `200`           | Max distance (1–200) the Turo spawns from the player              |
| `Config.WaitTime`         | `2`             | Seconds between calling and the car spawning                      |
| `Config.CanCallInsideVehicle` | `false`     | Allow calls from inside another vehicle                           |
| `Config.CommandName`      | `"turo"`        | Rename the command                                                |
| `Config.CommandCooldownTime` | `5`          | Cooldown (seconds); `0` disables                                  |
| `Config.DeleteTaxi`       | `false`         | Auto-delete the car after the player exits                        |
| `Config.DeleteTaxiAfterTime` | `10`         | Seconds to wait before deletion                                   |
| `Config.Price`            | `1000`          | Cost per call; `0` for free                                       |
| `Config.PriceType`        | `'bank'`        | `'money'` \| `'bank'` \| `'black_money'`                          |
| `Config.DiscordLogs`      | `true`          | Send a webhook message on every successful call                   |

## Changelog

### 1.2.0
- **Fix:** QBCore payment was broken — an undefined `Player` reference (should have been `player`) meant the command errored and never charged players. Now correctly uses the local `player` returned by `QBCore.Functions.GetPlayer`.
- **Fix:** `SendDiscordLog` now short-circuits when the webhook is still the placeholder `WEBHOOK` string, so unconfigured servers don't spam HTTP errors.
- **Cleanup:** `Config.lua` loaded once as `shared_scripts` instead of twice.
- **Cleanup:** Added `lua54 'yes'` and locals for `steam` / `msg`.

## Credits

- Originally based on **taxisCallTaxi** by **Taxis8** (MIT licensed — see `LICENSE`)
- Rebranded, fixed, and maintained by **UNO** for **Dallas RP**

## License

MIT — see [`LICENSE`](LICENSE).
