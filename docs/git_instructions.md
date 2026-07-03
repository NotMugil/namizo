## commit conventions

- follow conventional commits: `<type>(<scope>): <subject>`
- everything lowercase, including type, scope, and subject — no capitals anywhere
- types: feat, fix, refactor, chore, test, docs
- scope: the module (history, anime, list, player, auth, schedule, ui, di, core)
- subject: generic and short, not a detailed description of what changed
  - good: `refactor(anime): add repository layer`
  - bad: `refactor(anime): add anime repository with cache-first read merging anilist and tvdb data with ttl based invalidation`
- no commit body/description by default
- if a body is truly needed for context a future reader can't infer from the title, keep it to one short generic line, not a bullet list or explanation
- no periods at end of subject line
- imperative mood: "add", "wire", "remove" — not "added", "adds", "wiring"

## branching & merge strategy

- do all migration work on a feature branch, not directly on main
  - e.g. `refactor/repository-layer`, or per-phase branches like `refactor/history-repo` if preferred
- commit freely and granularly on the branch — one commit per step, following the commit conventions above
- do not push directly to main
- when a phase (or set of phases) is complete and verified, open a PR and squash merge into main
  - the branch's granular commits stay for local bisecting/rollback during the work
  - main only receives one clean commit per squash-merged phase
- squash commit message follows the same conventions: lowercase, conventional commits, generic short subject, no body unless essential