Phased rollout
Phase 0 — scaffolding, zero behavior change

Add core/result.dart, core/failure.dart
Create empty domain/, data/, cache/, di/, application/services/ folders
Nothing existing is touched — pure addition, safe to merge immediately
Good slot for landing husky/conventional-commits since tooling is already being touched

Phase 1 — Drift reorganization

Move existing tables into cache/tables/, split query logic into cache/dao/
Mechanical move-and-rewire, no network involved, lowest risk in the whole plan

Phase 2 — history module (the template)

domain/history/repository.dart (interface) + progress.dart (entity)
data/history/local.dart wraps existing Drift calls unchanged
data/history/repository.dart implements the interface over local.dart
di/repositories.dart exposes it
Swap the one call site that touches watch progress to go through the repository, delete the direct Drift call
This phase's shape (interface → impl → DI → swap → delete) repeats for every module after it

Phase 3 — schedule module

Same shape as phase 2, but now with a real network datasource (data/schedule/anilist.dart)
Confirms the pattern holds once a remote source is involved, before you hit the harder merge case

Phase 4 — anime module (metadata provider consolidation lands here)

Move .graphql files into data/anime/graphql/
Build anilist.dart + tvdb.dart datasources wrapping current provider logic
Build mapping.dart (anilist_id↔tvdb_id) and mapper.dart (merge logic)
data/anime/repository.dart ties it together with cache-first reads
Swap application/anime/detail/, then search/, then trending/ one at a time — not all at once
This is the module where your existing metadata-provider cleanup and the repository introduction become the same unit of work

Phase 5 — player module

data/player/kwik.dart + unpacker.dart wrap your existing extraction logic verbatim
data/player/repository.dart owns retry-on-403 (referer/token re-resolution)
Introduce application/services/player.dart here too, since the plumbing's already open

Phase 6 — auth + list modules together

data/auth/oauth.dart + tokens.dart + repository.dart
data/list/anilist.dart (mutations) + local.dart (queue) + repository.dart
application/services/sync.dart — the offline-safe mutation queue is genuinely new functionality, not a wrap of existing code, so give this more time than the earlier phases

Phase 7 — UI reshuffle

Split ui/common/ into ui/design_system/ + ui/common/, rename screen files to screen.dart
Move nav into app/router/
Pure UI, zero data-layer risk — can run in parallel with any phase above, or last, your call

Phase 8 — di/ split

Once every repository exists, split the by-then-bloated single providers file into di/network.dart, di/repositories.dart, di/datasources.dart, di/services.dart
Do this last since splitting a file that's still actively growing just creates merge friction