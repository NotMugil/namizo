# Namizo repository-layer migration — agent execution spec

This document is written to be handed to a coding agent (Claude Code or similar) as a
standing instruction set. It describes the target architecture, the non-negotiable rules,
and a phase-by-phase execution plan for introducing a repository layer into Namizo without
breaking the app at any intermediate step. Each phase is independently mergeable and leaves
the app in a fully buildable, fully runnable state.

The agent should treat each phase as a self-contained task. Do not start phase N+1 until
phase N's acceptance criteria are met. If a phase cannot be completed without violating a
rule in this document, stop and surface the conflict rather than improvising around it.

---

## 0. Non-negotiable rules

These apply across every phase. Violating any of these is a failed phase regardless of
whether the code compiles.

1. **Never break the running app.** After every commit, `flutter analyze` must pass with
   zero new errors and the app must launch. Prefer many small commits over one large one.
2. **Wrap before you rewrite.** When migrating existing logic (a datasource, a Drift query,
   the kwik unpacker, etc.), the first commit wraps the existing implementation unchanged
   behind the new interface. Do not refactor the internal logic and change the architecture
   in the same commit — that makes regressions impossible to bisect.
3. **Interfaces live in `domain/`, implementations live in `data/`.** `domain/` must never
   import anything from `data/`, `application/`, `ui/`, `cache/`, or any package that isn't
   pure Dart (no `flutter/material.dart`, no `dio`, no `drift`, no `ferry`). `domain/` is
   plain Dart only — entities and abstract repository classes.
4. **`application/` (Riverpod) depends only on `domain/` interfaces**, never on
   `data/*/repository.dart` implementations directly, and never on datasources. If a
   provider imports anything from `data/`, that is a rule violation — it should be getting
   the repository from `di/repositories.dart` instead, typed as the `domain/` interface.
5. **`ui/` depends only on `application/`.** Screens and widgets never import `domain/` or
   `data/` directly. If a screen needs a domain entity type (e.g. `Anime`), that's fine —
   entities are plain data classes and are meant to flow up through the layers — but the
   screen must obtain the data via an `application/` provider, not by calling a repository
   itself.
6. **One direction of dependency only**: `ui → application → domain ← data`. Note `data`
   points at `domain` (implements its interfaces) but `domain` never points at `data`.
7. **No behavior changes bundled with structural moves.** A commit that moves a file must
   not also change what that code does. If a bug is discovered mid-migration, log it and
   fix it in a separate commit.
8. **Every repository method returns `Result<T, AppFailure>`, never throws.** Datasources
   may throw (that's normal for network/DB layers) — the repository implementation is
   responsible for catching and converting to `Result`. This conversion boundary lives
   exactly at the repository, nowhere else.
9. **File naming**: see section 2. Do not deviate from the pattern even if it means two
   files across the tree share a name (`repository.dart` will appear ~7 times — that is
   expected and correct).
10. **Do not touch `ui/` structure while working on `domain/`/`data/`/`application/`
    phases, and vice versa.** These are independent workstreams (Phase 7 is UI-only) and
    mixing them in one diff makes review and rollback harder.

---

## 1. Target dependency graph

```
ui/            (Flutter widgets, screens)
  ↓ depends on
application/   (Riverpod providers, state, orchestration services)
  ↓ depends on
domain/        (entities, abstract repositories — pure Dart, no Flutter/network/DB imports)
  ↑ implemented by
data/          (repository implementations, datasources, mappers, GraphQL operations)
  ↓ depends on
cache/         (Drift database, tables, DAOs)
core/          (network clients, Result/Failure types — used by data/ and application/)
di/            (wires everything together — the only place that imports from every layer)
```

`di/` is the single exception to the layering rule — its entire job is to import
concrete types from every layer and expose them as `Provider`s typed to the `domain/`
interface. No other file should do this.

---

## 2. File and folder naming convention

**Rule: the folder encodes the domain, the filename encodes the role.** Never repeat the
domain name in the filename.

| Role | Filename | Location pattern |
|---|---|---|
| Entity | `<noun>.dart` | `domain/<module>/<noun>.dart` |
| Repository interface | `repository.dart` | `domain/<module>/repository.dart` |
| Repository implementation | `repository.dart` | `data/<module>/repository.dart` |
| Remote datasource | `<source_name>.dart` | `data/<module>/anilist.dart`, `data/<module>/tvdb.dart` |
| Local datasource | `local.dart` | `data/<module>/local.dart` |
| Mapper (DTO → entity) | `mapper.dart` | `data/<module>/mapper.dart` |
| Riverpod provider | `provider.dart` | `application/<module>/[<submodule>/]provider.dart` |
| Provider state class | `state.dart` | `application/<module>/[<submodule>/]state.dart` |
| Orchestration service | `<verb/noun>.dart` | `application/services/tracking.dart` |
| Screen widget | `screen.dart` | `ui/screens/<screen_name>/screen.dart` |
| Screen-local widget | `<widget_name>.dart` | `ui/screens/<screen_name>/widgets/<name>.dart` |
| Drift table | `<noun>.dart` | `cache/tables/<noun>.dart` |
| Drift DAO | `<noun>.dart` | `cache/dao/<noun>.dart` |

Module names (`<module>` above): `anime`, `list`, `schedule`, `history`, `auth`, `player`.
These are fixed — do not introduce new top-level modules without updating this document.

**GraphQL files**: short filenames (`detail.graphql`, `search.graphql`, `save.graphql`),
but the GraphQL **operation name** inside the file must be globally unique and descriptive
(`query AnimeDetail`, `query AiringSchedule`, `mutation SaveMediaListEntry`) since Ferry
codegen derives Dart class names from the operation name, not the filename. Generated
`.gql.dart` files live next to their `.graphql` source, same folder.

---

## 3. Core types (build these first, Phase 0)

### 3.1 `core/result.dart`

A sealed `Result<T, F>` type with `Ok`/`Err` variants. Must support:
- `map`, `flatMap` / `andThen`
- `fold(onOk, onErr)`
- `isOk`, `isErr` getters
- Pattern-matchable via sealed class + switch expressions (Dart 3)

### 3.2 `core/failure.dart`

A sealed `AppFailure` class with at minimum these variants, since every module will need
a subset of these:
- `NetworkFailure` (connectivity, timeout — includes optional `statusCode`)
- `NotFoundFailure`
- `CacheFailure` (Drift read/write errors)
- `AuthFailure` (token missing/expired/rejected — distinct from generic network, because
  UI needs to react to this by prompting re-login)
- `RateLimitFailure` (AniList/TVDB 429 — include optional `retryAfter`)
- `ParseFailure` (mapper/DTO conversion errors — these indicate a schema drift and should
  be logged distinctly from network errors)
- `UnknownFailure` (wraps an unexpected exception, keep the original for logging)

Every `data/*/repository.dart` implementation must catch datasource exceptions and map
them to one of these variants — never let a raw exception escape a repository method.

---

## 4. Phase-by-phase execution

Each phase below lists: **scope**, **exact steps**, **acceptance criteria**, and **do
not** items. Follow them in order.

### Phase 0 — Scaffolding

**Scope**: pure addition, touches zero existing files.

Steps:
1. Create empty folders: `domain/`, `data/`, `cache/`, `di/`, `application/services/`.
2. Add `core/result.dart` and `core/failure.dart` per section 3.
3. Add a `test/core/result_test.dart` and `test/core/failure_test.dart` covering the
   basic construction/fold/map behavior.
4. Set up the husky/conventional-commits tooling now if not already done — this is a
   natural checkpoint since tooling is already being touched.

Acceptance criteria:
- `flutter analyze` passes.
- New unit tests pass.
- No existing file is modified.

Do not: touch any existing provider, widget, or datasource in this phase.

---

### Phase 1 — Drift reorganization

**Scope**: move existing Drift table/query definitions into `cache/`. No repository
pattern yet — this phase only relocates persistence code.

Steps:
1. Identify every existing Drift table definition currently scattered in the codebase.
   Move each into `cache/tables/<noun>.dart` unchanged (copy the class, update the
   `@DriftDatabase(tables: [...])` reference).
2. Extract query methods that currently live inline (e.g. inside a provider or a
   direct-Drift-call class) into `cache/dao/<noun>.dart` DAO classes. A DAO method should
   be a thin wrapper around a Drift query — no business logic, no mapping to domain
   entities (that happens in Phase 2+, at the repository level).
3. Update `cache/database.dart` to reference the new table locations and regenerate
   Drift's generated code (`dart run build_runner build`).
4. Update every existing call site that touched Drift directly to call the new DAO
   instead. This is a pure rename/rewire — the SQL/query logic must be byte-for-byte
   equivalent to what existed before.

Acceptance criteria:
- App builds, watch-history and any other existing Drift-backed feature works identically
  to before the phase (manually verify: mark an episode watched, restart app, confirm
  persisted).
- No new repository/interface code introduced yet — that starts in Phase 2.

Do not: introduce `domain/history/repository.dart` in this phase. Keep this phase scoped
to persistence-layer reorganization only.

---

### Phase 2 — `history` module (reference template)

**Scope**: this phase establishes the interface → impl → DI → swap → delete pattern that
every subsequent module repeats. Treat the resulting code as the canonical example other
phases should visually match.

Steps:
1. `domain/history/progress.dart` — define the `WatchProgress` entity (whatever fields
   the existing Drift table currently tracks: episode id, position, duration, updated-at).
2. `domain/history/repository.dart` — abstract class, e.g.:
   ```dart
   abstract class HistoryRepository {
     Future<Result<WatchProgress?, AppFailure>> getProgress(int episodeId);
     Future<Result<void, AppFailure>> saveProgress(WatchProgress progress);
     Future<Result<List<WatchProgress>, AppFailure>> getAllProgress();
   }
   ```
   Method signatures must cover every operation the current UI actually performs — audit
   existing call sites before finalizing this interface.
3. `data/history/local.dart` — thin wrapper around the `cache/dao/history.dart` DAO from
   Phase 1. This class's job is solely to exist as an injectable seam; it should not
   contain logic beyond calling the DAO.
4. `data/history/repository.dart` — implements `HistoryRepository`, calls `local.dart`,
   catches any exception and converts to `AppFailure`, wraps successful results in `Ok`.
5. `di/repositories.dart` — add:
   ```dart
   final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
     return HistoryRepositoryImpl(local: ref.watch(historyLocalProvider));
   });
   ```
   (`historyLocalProvider` goes in `di/datasources.dart`.)
6. Update `application/history/provider.dart` (create if it doesn't exist) to depend on
   `historyRepositoryProvider` instead of calling Drift/DAO directly.
7. Update the one or two UI call sites that read/write watch progress to go through the
   `application/history/provider.dart` provider, if they weren't already.
8. Delete any now-dead direct-DAO-call code path outside `data/history/local.dart`.

Acceptance criteria:
- Marking an episode watched and resuming playback works identically to before.
- `domain/history/repository.dart` has zero non-Dart imports (verify manually — this is
  the check that will be repeated for every future domain interface).
- A fake `HistoryRepository` can be constructed in a test and injected in place of
  `historyRepositoryProvider` — write one such test as proof the seam works.

Do not: add any TVDB/AniList-specific code here. History is local-only and should stay
that way — resist scope creep into syncing progress to AniList (that's Phase 6).

---

### Phase 3 — `schedule` module

**Scope**: repeats Phase 2's shape but introduces a real remote datasource. Purpose is to
prove the pattern before the harder multi-source merge in Phase 4.

Steps:
1. `domain/schedule/schedule.dart` — `AiringSchedule` entity.
2. `domain/schedule/repository.dart` — abstract `ScheduleRepository` with a
   `getUpcoming()` (or equivalent) method.
3. Move the existing AniList schedule GraphQL query into
   `data/schedule/graphql/queries/airing.graphql` with operation name
   `query AiringSchedule`. Run codegen.
4. `data/schedule/anilist.dart` — wraps the Ferry-generated request/response classes,
   returns a raw DTO (not yet the domain entity).
5. `data/schedule/repository.dart` — calls `anilist.dart`, maps DTO → `AiringSchedule` via
   an inline mapping function (a dedicated `mapper.dart` is optional at this size — only
   add one if the mapping logic exceeds ~15 lines), catches exceptions into `AppFailure`.
6. Wire into `di/repositories.dart` and `di/datasources.dart`.
7. Swap `application/schedule/provider.dart` to depend on the interface.

Acceptance criteria:
- Schedule screen renders identically to before.
- `flutter analyze` clean, no `domain/schedule/` file imports anything Flutter/network/DB.

Do not: add caching (TTL/local persistence) in this phase unless it already existed before
the migration — introduce caching for schedule in a follow-up if desired, but don't bundle
a new caching strategy into a structural migration phase.

---

### Phase 4 — `anime` module (metadata consolidation)

**Scope**: the largest phase. This is where the existing "consolidate redundant metadata
providers" work and the repository introduction merge into one effort. Break this phase
into sub-steps and commit each separately — do not attempt this as one commit.

Steps:
1. `domain/anime/anime.dart`, `domain/anime/episode.dart` — define the entities that
   represent the **merged** AniList+TVDB view. Field-level provenance should be documented
   in code comments (e.g. `// source: AniList` / `// source: TVDB` above each field) so
   future maintainers know which upstream API owns which field without re-deriving it.
2. Move `.graphql` files into `data/anime/graphql/queries/detail.graphql` (operation
   `query AnimeDetail`) and `search.graphql` (operation `query SearchAnime`), plus a
   shared `data/anime/graphql/fragments/fields.graphql` fragment for common `Media`
   fields. Run codegen.
3. `data/anime/anilist.dart` — wraps AniList GraphQL calls, returns raw DTOs.
4. `data/anime/tvdb.dart` — wraps TVDB REST calls, returns raw DTOs.
5. `data/anime/mapping.dart` — resolves `anilist_id ↔ tvdb_id`. Implementation:
   - Check `cache/tables/mappings.dart`-backed local table first.
   - On miss, resolve via `idMal` (present in the AniList response) against whatever
     mapping source is chosen (e.g. a bundled/periodically-refreshed Fribb's list, or a
     TVDB search fallback keyed by title).
   - Persist resolved mappings — treat this table as near-permanent, not TTL'd.
6. `data/anime/mapper.dart` — pure functions merging an AniList DTO + TVDB DTO into an
   `Anime`/`Episode` entity. Document the authoritative-source decision per field here
   (e.g. AniList wins title/synopsis/score/status; TVDB wins episode images/absolute
   numbering) — this file is the single place that decision should be encoded.
7. `data/anime/local.dart` — Drift-backed cache read/write for merged `Anime` records,
   keyed by `anilist_id`, with the TTL policy carried over from whatever existed in the
   current metadata providers (tiered: shorter TTL for airing anime, longer for finished).
8. `data/anime/repository.dart` — orchestrates: check `local.dart` cache → if stale/miss,
   call `anilist.dart` + `tvdb.dart` (can be concurrent via `Future.wait`) → resolve
   mapping via `mapping.dart` → merge via `mapper.dart` → write back to `local.dart` →
   return `Result<Anime, AppFailure>`.
9. Wire into `di/`.
10. Swap `application/anime/detail/provider.dart` first (single screen, easiest to
    verify), commit, verify manually. Then `application/anime/search/provider.dart`.
    Then `application/anime/trending/provider.dart`. Each is its own commit.
11. Once all three are swapped and verified, delete the old (pre-migration) metadata
    provider files entirely.

Acceptance criteria (check after each sub-step, not just at the end):
- Anime detail screen shows identical data (title, synopsis, episode list, images) before
  and after.
- Search results unchanged.
- A forced cache-miss (clear the local table) still resolves correctly end-to-end.
- No leftover references to the old pre-migration metadata provider classes anywhere in
  the codebase (`grep` for the old class names before closing this phase).

Do not: change the merge/authoritative-field decisions from whatever the current app
already does, even if you notice something that looks like a bug — log it separately.
This phase is a structural move of existing decisions, not a redesign of them.

---

### Phase 5 — `player` module

**Scope**: wraps the kwik extraction logic. This is scraping/extraction logic, treat it
as more fragile than the GraphQL-backed modules — favor smaller commits.

Steps:
1. `domain/player/source.dart` — `StreamSource` entity (the resolved `.m3u8` URL plus
   whatever headers/referer/token metadata playback needs).
2. `domain/player/repository.dart` — abstract `PlayerRepository` with a
   `resolveSource(episodeId)` method.
3. `data/player/kwik.dart` — wraps the existing embed-page fetch + `sources` extraction,
   unchanged from current behavior.
4. `data/player/unpacker.dart` — the existing Dean-Edwards-packer unpacking logic, moved
   verbatim.
5. `data/player/repository.dart` — calls `kwik.dart`/`unpacker.dart`, owns retry policy
   for segment-level 403s (re-resolve token, one retry, then surface `AppFailure`).
6. Wire into `di/`.
7. `application/services/player.dart` — new orchestration service: resolves a source via
   `PlayerRepository`, and (stub for now, filled in during Phase 6) will report progress
   via `HistoryRepository`/`TrackingService`.
8. Swap the player screen's provider to depend on `PlayerRepository` via the service.

Acceptance criteria:
- Playback works identically, including on sources that previously required the
  referer/token workaround.
- A deliberately-expired token scenario still surfaces a clear `AppFailure` rather than a
  silent failure or crash.

Do not: change the extraction/unpacking algorithm itself in this phase, even if you spot
an opportunity to make it more robust — track that as a follow-up, not part of the
structural migration.

---

### Phase 6 — `auth` + `list` modules

**Scope**: these are sequenced together because list sync depends on auth existing. This
phase includes genuinely new functionality (the offline-safe mutation queue), not just a
wrap of existing code — budget more review time here than prior phases.

Steps:
1. `domain/auth/session.dart` — `AuthSession` entity (token, expiry if known, user id).
2. `domain/auth/repository.dart` — abstract `AuthRepository`: `login()`, `logout()`,
   `getSession()`, `isAuthenticated()`.
3. `data/auth/oauth.dart` — AniList implicit-grant flow (launch URL, extract token from
   redirect fragment). Move existing OAuth code here unchanged if it exists; otherwise
   this is new code — flag it as such in the PR description.
4. `data/auth/tokens.dart` — `flutter_secure_storage` wrapper. Token storage must use
   secure storage, never Drift/shared_prefs — this is a hard requirement, not a style
   preference.
5. `data/auth/repository.dart` — implements `AuthRepository` over `oauth.dart` +
   `tokens.dart`.
6. `core/network/interceptors/auth.dart` — attaches `Authorization: Bearer <token>` to
   outgoing AniList GraphQL requests; on `401`, clears the stored token and triggers
   `AuthRepository`'s "session invalidated" state (application layer should expose this as
   an observable so the router guard in Phase 7 can react).
7. `domain/list/entry.dart` — `ListEntry` entity (media id, status enum, score, progress).
8. `domain/list/repository.dart` — abstract `ListSyncRepository`:
   `updateStatus(entry)`, `getPendingCount()`.
9. `cache/tables/entries.dart` + `cache/dao/entries.dart` — local queue table with a
   `pendingSync` boolean column, following the Phase 1 DAO pattern.
10. `data/list/graphql/mutations/save.graphql` (operation `mutation SaveMediaListEntry`)
    and `delete.graphql`. Run codegen.
11. `data/list/anilist.dart` — wraps the mutation call.
12. `data/list/local.dart` — queue read/write via the DAO from step 9.
13. `data/list/repository.dart` — `updateStatus()` writes optimistically to `local.dart`
    with `pendingSync: true` and returns immediately (`Ok`) — it does not wait on the
    network call.
14. `application/services/sync.dart` — `SyncService`: on connectivity regain (use
    whatever connectivity-detection is already available, or `connectivity_plus` if none
    exists), drains the pending queue via `data/list/anilist.dart`, marks entries synced
    on success, and on failure applies a defined conflict policy — **last-write-wins with
    a user-visible toast is the default**; do not silently drop failed syncs.
15. Wire everything into `di/`.
16. `application/list/status/provider.dart` — status-selector UI calls this, which calls
    `ListSyncRepository.updateStatus()` — no direct AniList calls from the provider.
17. `application/auth/provider.dart` — exposes auth state to the login screen and to the
    Phase 7 router guard.

Acceptance criteria:
- Updating a status while offline: UI reflects the change immediately, entry persists
  across app restart with `pendingSync: true`, and syncs automatically once connectivity
  returns (test by toggling airplane mode).
- Token expiry (`401` from AniList) results in a clear re-login prompt, not a silent
  failure or infinite retry loop.
- No AniList access token is ever written to Drift, logs, or crash reports — audit for
  this explicitly before closing the phase.

Do not: proxy list-sync mutations through any backend — this stays client-to-AniList
direct, using the user's own token, per the earlier architectural decision to keep writes
thin.

---

### Phase 7 — UI reorganization

**Scope**: pure UI restructuring. Independent of Phases 2–6 — can run in parallel with any
of them, or last. Zero data-layer risk.

Steps:
1. Split `ui/common/` into `ui/design_system/` (generic, reusable, no domain knowledge —
   buttons, cards, chips, dialogs, typography, spacing, icons, animations) and
   `ui/common/` (app-specific shared widgets that do carry some domain awareness, e.g.
   `error.dart` that knows how to render an `AppFailure`).
2. Rename every screen's entry-point file to `screen.dart` inside its own folder, per the
   naming convention in section 2.
3. Move navigation/router code into `app/router/` (`router.dart`, `routes.dart`,
   `guards.dart`). Add an auth guard here that redirects to the login screen when a
   route requires authentication and `application/auth/provider.dart` reports no session
   — this is the natural point to wire in the Phase 6 auth state.

Acceptance criteria:
- Every screen still renders and navigates identically.
- No widget file imports anything from `data/` or `domain/` directly — spot-check a
  sample of screens to confirm they only import from `application/`.

Do not: change visual design/styling as part of this phase — this is a file-organization
pass only. Visual/design-system work is a separate effort.

---

### Phase 8 — `di/` split

**Scope**: final cleanup once every repository from Phases 2–6 exists.

Steps:
1. Split the single accumulated providers file into `di/network.dart` (Dio/Ferry client
   instances, interceptors), `di/database.dart` (Drift database instance),
   `di/datasources.dart` (all datasource providers), `di/repositories.dart` (all
   repository providers, typed to `domain/` interfaces), `di/services.dart`
   (`application/services/*` providers), `di/auth.dart` (auth-specific wiring, since it
   has the most cross-cutting concerns via the interceptor).
2. Update all imports referencing the old single file.

Acceptance criteria:
- `flutter analyze` clean.
- No `di/` file exceeds roughly 150 lines — if one does, it's a sign that file needs
  further splitting by module rather than by concern.

Do not: run this phase early. Splitting a DI file that's still actively growing (i.e.
before Phase 6 is done) creates repeated merge conflicts for no benefit — this is
deliberately sequenced last.

---

## 5. Verification checklist (run at the end of every phase, not just the end of the project)

- [ ] `flutter analyze` — zero new errors/warnings.
- [ ] `flutter test` — all existing tests pass, new tests for this phase pass.
- [ ] App launches and the specific feature touched in this phase behaves identically to
      pre-phase behavior (manual smoke test, described per-phase above).
- [ ] `domain/` files touched in this phase import only `dart:core` and other `domain/`
      files — no Flutter, no `dio`/`ferry`/`drift` packages.
- [ ] No file in `ui/` or `application/` imports from `data/` directly.
- [ ] Git history for the phase is a sequence of small, individually-revertible commits,
      not one large squashed change.
- [ ] Old/dead code from before the phase's migration is deleted, not left alongside the
      new code "just in case."

## 6. What to do if a phase reveals a pre-existing bug

Do not fix it inline as part of the structural migration commit. Note it (a code comment
referencing a tracked issue, or a follow-up task) and continue the migration with the
existing (buggy) behavior preserved. Bug fixes and structural migrations should never
share a commit — this keeps the migration itself risk-free and bisectable, and keeps bug
fixes reviewable on their own merits.