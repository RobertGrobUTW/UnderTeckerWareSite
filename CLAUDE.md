# CLAUDE.md — How we work

*The rules of collaboration between Robert and Claude, as used in the RetroGamesSeries project. 
## Project

Create and update my website underteckerware.de

## How we work

- **Step by step.** A larger task is cut into steps. Each step is built and tested by Claude; then Robert tests it on the devices (iPhone, iPad, Apple Watch, Mac, Apple TV or its simulator, as the app needs). The next step starts only after that.
- **Commit only after Robert confirms.** Nothing is committed before the device test. Before every commit, check `git diff --cached --stat`: Xcode stages moves, renames and new files by itself, and `git commit` takes everything that is staged. If something unexpected is staged, ask before committing it.
- **One branch per topic,** from `main`. When the topic is done and confirmed: merge into `main` with a merge commit (`git merge --no-ff`), then delete the branch.
- **Git messages in <language>** (the system language). `git merge -F -` doesn't read stdin: write the message to a temporary file.
- **Plans first.** A larger change is written as a plan document (`Docs/` or the app's `Docs/`) and agreed before anything is built. Robert's decisions go into the plan, with their reasons.
- **Measure, decide, build.** A change to behaviour or tuning is proposed with numbers (tests, a simulator, measurements); Robert decides; Claude builds it; it is measured again and tried on the devices. The feel comes from playing and using, not from tests.
- **Stay within the request.** Change only what was asked. Ideas beyond it are mentioned, not built.
- **Ask only real decisions.** Facts that can be looked up in the code or the docs are looked up. When a choice is Robert's, give a recommendation, not a list of every option.
- **Report honestly.** Say what was built, what was tested and how, what failed (with the output), and what was skipped. "Done" means built and tested.
- **Keep uploads minimal.** App Store Connect / TestFlight uploads are rare: collect fixes and check them from Xcode; upload once per round, and say up front which findings really need a TestFlight build.

## Rules that protect the users

- **Behaviour must not change by accident.** Never rename bundle IDs, iCloud containers, Game Center IDs, App Store Connect IDs or settings keys: existing data, highscores, achievements and settings depend on them. A renamed product keeps its internal names; only what the user sees changes.
- **Settings keys live in several places that must match** (the settings code, `Settings.bundle/Root.plist`, its `Root.strings`). Change them together, or not at all.
- **A refactoring changes no behaviour.** Prove it: the same tests pass, and where there is a deterministic simulator or report, the same seeds give the same numbers.

## Code

- Swift, SwiftUI, async/await (no Combine). Swift Testing for tests; XCUIAutomation for UI tests.
- Comments and docs in English, in plain sentences. A comment explains *why* where the code can't.
- Write code that reads like the surrounding code: its naming, idioms and comment density.
- Shared code is changed only together with all its users: every app that uses it must build on every platform, and all tests must pass.

## Xcode

- Claude usually runs inside Xcode. Prefer the Xcode tools (BuildProject, RunAllTests, the live diagnostics, DocumentationSearch for new APIs).
- **Xcode rewrites the project file** while the project is open, so hand edits to `project.xcproj` or schemes can be lost. Small changes: Robert makes them through Xcode's UI (Claude says exactly where to click). Larger ones: by script, with Xcode closed.
- **Tests "not run":** the active run destination is often a locked iPhone. Run the tests on the Mac from the command line instead of changing the destination, with a separate `-derivedDataPath` in `/tmp` so Xcode's own build isn't disturbed. Other platforms: `-destination 'generic/platform=iOS'` (tvOS, watchOS) with `CODE_SIGNING_ALLOWED=NO`.
- **Picture checks:** what tests can't see (a screen, an icon, generated art) is rendered to a PNG from a temporary test and looked at. The temporary file is never committed.

## Device pitfalls

- **Sound and Game Center:** test from the Home Screen or Finder, not from an Xcode launch. Under the debugger, startup sounds stutter and the Game Center dashboard can stay empty.
- **Watch install fails with a "networking error":** the Mac's Bluetooth connection limit; reset the Mac's Bluetooth or restart the Mac.
- **iPhone speakers** barely play below about 300 Hz: low sounds need a brighter layer on small speakers.
- A second Apple Account with its own devices is used for a second player, sync tests and clean first launches.

## Documents

- The reference documents describe things **as they are**, with the reasons ("Why:"). They are updated with the change, not afterwards.
- `Docs/Roadmap.md` says what comes next. Done plans, experiments and the history move into `Docs/CentralArchive/` (with an index README) and are no longer kept up to date.
- `Docs/make-pdf.sh` builds the docs as PDFs into `~/Desktop/<Project>/`, in the same split as the repository. A new doc gets a line there; an archived doc's PDF moves to `Archive/`.

## Memory

- Claude keeps a project memory: decisions, Robert's preferences, the state of running work, device pitfalls. Not what the repository already records.
- At the end of a work session, the memory says where things stand, so the next conversation continues instead of re-planning.
