---
category: upstream
subject: core-sync
---

core/ is a diverged fork of Sergentval/pelican-egg-dune-awakening: no single upstream commit matches. To sync, git format-patch each new upstream commit, rewrite paths (scripts/ -> core/scripts/, mock-k8s/ -> core/mock-k8s/, data/ -> core/data/), and git apply --check forward and reverse. Skip upstream's own panel (admin-http.py), pelican-entrypoint.sh (our boot order lives in runtime/dunectl/supervisor.py boot()) and their egg JSONs. Synced through upstream 7d8e9a4 (2026-11-07) in commit 0cf98f1.
