---
category: game-updates
subject: update-checklist
---

User expects every game update to reach the whole build, not one page. Checklist per update: (1) world-template.yaml partitions (auto-seeded by prestart template_partition_pairs); (2) Funcom's director_config.ini from the director image (auto-followed since 0.22.0 via .game/.base files in server/state); (3) depot scripts/setup/config/*.ini for new settings + defaults; (4) server binary EServerCustomSetting enum; (5) display names in discord.py MAP_NAMES, instances.py HUBS/UPCOMING; (6) items.json/item-data.json (from dune-admin; game paks are Oodle, unreadable here); (7) Map page needs image + world bounds (world.py MAPS). Funcom publishes client updates before the self-hosted server (app 4754530): a newer client is refused with "connecting with invalid version". `upgrade` never rebuilds mock-k8s: Go changes need a Reinstall.
