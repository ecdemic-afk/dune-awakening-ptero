---
category: game-updates
subject: settings-sources
---

Before adding a UserServerCustomSettings entry, read Funcom's depot file scripts/setup/config/UserServerCustomSettings.ini: it gives defaults, ranges and meanings, and comments out duplicates (GatheringAmount = mining_output, bAllowSandstorms/bAllowSandworms = sandstorms_enabled/sandworms_enabled) that the schema must not expose. Only settings missing from it (PVPMode, ColdBuildupRate, m_LandsraadCycleDurationInHoursDedicatedServer) need the binary: UE reflection param structs, type byte at +0x18 (0x0a float, 0x4c bool, 0x1e enum, 0x03 int), found via R_X86_64_RELATIVE relocs whose addend is the name string. Funcom's built-in director_config.ini lives in the director image at Tools/Battlegroups/Director/BattlegroupDirector/ and lists maps ahead of the self-hosted world template, so the Director logs "Failed to parse instancing mode <map>" for them.
