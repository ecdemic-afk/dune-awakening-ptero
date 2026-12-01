---
category: game-updates
subject: finding-server-changes
---

Patch notes never give internal names. Download the server with SteamCMD on Windows (+@sSteamCmdForcePlatformType linux, app 4754530 live / 3104830 PTC, anonymous) and read: scripts/setup/templates/world-template.yaml (partitions the Director routes), images/battlegroup/version.txt (server revision), server-db-utils.tar -> root/DuneSandbox/Database/49_world_partition_presets.sql + populate_map_names.sql + Upgrade/__order.txt (maps Funcom knows, even when the template omits them), and the server binary's `EServerCustomSetting::*` strings (authoritative list of UserServerCustomSettings; bool INI keys get a `b` prefix). Pak contents are compressed: string search there finds nothing. `steamcmd +app_info_print 4754530` shows the public build id/time without downloading. As of 2026-12-01 game 1.6.0.0 was live for clients but the self-hosted app was still on build 26591491 (1.5.20.2, Nov 11); 1.6 maps are PolarCap_1 and CB_Dungeon_TheFacility, already in the DB presets.
