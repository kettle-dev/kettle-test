# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [2.0.38] - 2026-12-24

- TAG: [v2.0.38][2.0.38t]
- COVERAGE: 97.48% -- 116/119 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Added

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 18 project files since the last release:
  - code and tests (1)
  - configuration (2)
  - dependencies (12)
  - other (2)
  - workflows (1)

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Fixed

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

## [2.0.37] - 2026-12-15

- TAG: [v2.0.37][2.0.37t]
- COVERAGE: 97.48% -- 116/119 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Changed

- [kc] kettle-jem/template: updated 11 project files since the last release:
  - code and tests (1)
  - dependencies (5)
  - documentation (2)
  - other (3)

### Fixed

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

## [2.0.36] - 2026-12-13

- TAG: [v2.0.36][2.0.36t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Changed

- [kc] kettle-jem/template: updated 14 project files since the last release:
  - code and tests (1)
  - dependencies (8)
  - documentation (2)
  - other (3)

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Fixed

- Fix load-time `NameError: uninitialized constant Kettle::Test::RSpec` when `kettle/test` is required in a context where RSpec is present as a dependency but not yet loaded (e.g. the Duel perf harness loading the project lib under `gemfiles/perf.gemfile`): require `rspec/core/version` before referencing `RSpec::Core::Version::STRING`.

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

## [2.0.35] - 2026-12-12

- TAG: [v2.0.35][2.0.35t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 23 project files since the last release:
  - code and tests (1)
  - dependencies (15)
  - documentation (2)
  - other (2)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

## [2.0.34] - 2026-12-06

- TAG: [v2.0.34][2.0.34t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Changed

- [kc] kettle-jem/template: updated 33 project files since the last release:
  - code and tests (1)
  - dependencies (10)
  - other (2)
  - workflows (20)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [2.0.33] - 2026-12-04

- TAG: [v2.0.33][2.0.33t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Changed

- [kc] kettle-jem/template: updated 12 project files since the last release:
  - code and tests (1)
  - dependencies (9)
  - other (2)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [2.0.32] - 2026-12-04

- TAG: [v2.0.32][2.0.32t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 35 project files since the last release:
  - code and tests (1)
  - configuration (1)
  - dependencies (13)
  - documentation (3)
  - other (9)
  - workflows (8)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.

- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false`) so macOS runner starvation does not turn the Current MRI badge red.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [2.0.31] - 2026-11-27

- TAG: [v2.0.31][2.0.31t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Changed

- [kc] kettle-jem/prepare: updated 14 project files since the last release:
  - dependencies (14)

- [kc] kettle-jem/template: updated 14 project files since the last release:
  - code and tests (2)
  - dependencies (10)
  - documentation (1)
  - other (1)

## [2.0.30] - 2026-11-15

- TAG: [v2.0.30][2.0.30t]
- COVERAGE: 97.46% -- 115/118 lines in 19 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 19 files
- 85.71% documented

### Added

- `Kettle::Test::ProgressFormatter`: opt-in (`KETTLE_TEST_EVENTS=1`) throttled `test_progress` NDJSON events for plain rspec runs, an adapter over `Kettle::Ndjson::TestProgress` (kettle-ndjson >= 0.1.24)

### Changed

- [kc] kettle-jem/prepare: updated 14 project files:
  - dependencies (14)

- [kc] kettle-jem/template: updated 16 project files:
  - code and tests (1)
  - dependencies (3)
  - other (3)
  - workflows (9)

## [2.0.29] - 2026-10-28

- TAG: [v2.0.29][2.0.29t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 8 project files:
  - code and tests (1)
  - dependencies (2)
  - documentation (1)
  - other (2)
  - workflows (2)

## [2.0.28] - 2026-10-25

- TAG: [v2.0.28][2.0.28t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 17 project files:
  - dependencies (17)

- [kc] kettle-jem/template: updated 13 project files:
  - code and tests (2)
  - dependencies (2)
  - documentation (1)
  - other (1)
  - workflows (7)

## [2.0.27] - 2026-10-15

- TAG: [v2.0.27][2.0.27t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 3 project files:
  - dependencies (3)

- [kc] kettle-jem/template: updated 1 project file:
  - other (1)

## [2.0.26] - 2026-10-15

- TAG: [v2.0.26][2.0.26t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 4 project files:
  - dependencies (4)

- [kc] kettle-jem/template: updated 30 project files:
  - code and tests (1)
  - other (1)
  - workflows (28)

## [2.0.25] - 2026-10-13

- TAG: [v2.0.25][2.0.25t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/template: updated 22 project files:
  - code and tests (1)
  - configuration (1)
  - dependencies (9)
  - documentation (1)
  - other (1)
  - workflows (9)

## [2.0.24] - 2026-10-10

- TAG: [v2.0.24][2.0.24t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - dependencies (12)

- [kc] kettle-jem/template: updated 6 project files:
  - code and tests (1)
  - dependencies (1)
  - documentation (1)
  - other (2)
  - workflows (1)

## [2.0.23] - 2026-09-27

- TAG: [v2.0.23][2.0.23t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 22 project files:
  - dependencies (22)
- [kc] kettle-jem/template: updated 35 project files:
  - code and tests (2)
  - dependencies (1)
  - other (2)
  - workflows (30)

### Fixed

- The kettle-test executable invokes its Bash runner explicitly on Windows platforms.

- The executable integration specs invoke the Ruby wrapper, which launches the Bash runner correctly on Windows.

## [2.0.22] - 2026-09-13

- TAG: [v2.0.22][2.0.22t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Fixed

- The run highlights no longer show a green check when the run failed without
  failed examples (a non-zero runner exit, or errors outside of examples such
  as a crashed parallel worker).

## [2.0.21] - 2026-08-28

- TAG: [v2.0.21][2.0.21t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 5 project files:
  - code and tests (1)
  - dependencies (1)
  - documentation (2)
  - other (1)

## [2.0.20] - 2026-08-12

- TAG: [v2.0.20][2.0.20t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- Prepare project for kettle-jem templates: updated 11 project files across dependencies (11).

- Apply kettle-jem templates: updated 7 project files across code and tests (1), configuration (1), dependencies (1), documentation (1), other (3).

### Fixed

- Fix the README Configuration link so release Markdown reference validation resolves its heading anchor.

## [2.0.19] - 2026-08-02

- TAG: [v2.0.19][2.0.19t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Fixed

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

## [2.0.18] - 2026-08-01

- TAG: [v2.0.18][2.0.18t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Changed

- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

## [2.0.17] - 2026-07-30

- TAG: [v2.0.17][2.0.17t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Added

### Fixed

- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260729-001 - Generated JRuby 9.4 workflows now use the
  legacy manual bundle install path, avoiding setup-time Bundler full-index
  failures against `gem.coop`.
- kettle-jem-template-20260729-002 - VersionGem bootstrap now preserves
  and templates dedicated `version_gem.rb` entrypoints even when the gemspec
  dependency is intentionally omitted, and generated anonymous-loader specs
  cover both `version.rb` and `version_gem.rb`.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so packaged template assets are included
  even when the gemspec is loaded from another working directory.

- Generated gemspec package file enumeration now avoids `Array#filter_map`, so
  JRuby 9.2 / Ruby 2.5 workflow jobs can parse the gemspec during Bundler
  install.

## [2.0.16] - 2026-07-28

- TAG: [v2.0.16][2.0.16t]
- COVERAGE: 92.63% -- 88/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 100.00% documented

### Added

- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.

- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

### Changed

- The `kettle-test` executable startup header is now shown only when
  `--verbose` is passed; `-v` and `--version` still print just the executable
  version and exit.

- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

### Fixed

- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.

- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.

- TruffleRuby dep-heads CI now uses current RubyGems and Bundler during setup,
  avoiding setup failures before the test suite starts.

## [2.0.15] - 2026-07-24

- TAG: [v2.0.15][2.0.15t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Changed

- The `kettle-test` executable now supports `-v` / `--version` and prints a
  standard startup header before invoking the test runner.

### Fixed

- The `kettle-test` executable now uses normal `require` loading for its version
  file, avoiding `require_relative` lint drift in shipped executables.

## [2.0.14] - 2026-07-23

- TAG: [v2.0.14][2.0.14t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Fixed

- Final run highlights now deduplicate identical failed-example lines emitted
  more than once by runner output streams.

## [2.0.13] - 2026-07-22

- TAG: [v2.0.13][2.0.13t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Fixed

- `kettle-test` now sets turbo_tests2 worker output to `quiet` by default when
  kettle-test silent mode is enabled, while preserving an explicit
  `TURBO_TESTS2_WORKER_OUTPUT` override.

## [2.0.12] - 2026-07-21

- TAG: [v2.0.12][2.0.12t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Changed

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.

- kettle-jem-template-20260720-002 - Generated development Gemfiles now use the
  released `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260720-003 - Generated StructuredMerge Git diff driver
  config now uses the installed `smorg-rb` Ruby driver name.
- kettle-jem-template-20260720-005 - Generated README Support & Community rows
  now include a RubyForum help badge.

## [2.0.11] - 2026-07-16

- TAG: [v2.0.11][2.0.11t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Fixed

- `kettle-test` now has regression coverage ensuring `file:line` RSpec
  selectors are forwarded unchanged to the default `turbo_tests2` runner.

## [2.0.10] - 2026-07-11

- TAG: [v2.0.10][2.0.10t]
- COVERAGE: 96.84% -- 92/95 lines in 17 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 17 files
- 90.00% documented

### Changed

- `require "kettle/test"` no longer loads `version_gem` by default; require
  `kettle/test/version_gem` for the optional `VersionGem::Basic` extension.

## [2.0.9] - 2026-07-01

- TAG: [v2.0.9][2.0.9t]
- COVERAGE: 96.81% -- 91/94 lines in 16 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 16 files
- 90.00% documented

### Fixed

- Package configured license files in gem release file lists.

## [2.0.8] - 2026-06-27

- TAG: [v2.0.8][2.0.8t]
- COVERAGE: 96.81% -- 91/94 lines in 16 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 16 files
- 90.00% documented

### Changed

- Runtime dependency `rspec-stubbed_env` now requires v1.0.5 or newer.

## [2.0.7] - 2026-06-24

- TAG: [v2.0.7][2.0.7t]
- COVERAGE: 96.81% -- 91/94 lines in 16 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 16 files
- 90.00% documented

### Changed

- Updated to latest kettle-jem template
  - Updated GHA SHA pins
  - Updated dependencies

## [2.0.6] - 2026-06-21

- TAG: [v2.0.6][2.0.6t]
- COVERAGE: 96.81% -- 91/94 lines in 16 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 16 files
- 90.00% documented

### Added

- Support JRuby 10.1, truffleruby 34.0

- Added support for JRuby 10.1 and TruffleRuby 34.0.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.
- Runtime dependency `turbo_tests2` now requires v3.1.4 or newer.

## [2.0.5] - 2026-06-10

- TAG: [v2.0.5][2.0.5t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Changed

- Retemplated project metadata and development tooling for `kettle-dev` 2.2.1
  and `yard-fence` 0.9.3.

- Retemplated development tooling for `kettle-dev` 2.2.3 and
  `kettle-soup-cover` 2.0.2.

### Fixed

- Restored `docs/CNAME` so the generated documentation site keeps its custom domain.

- Updated generated project metadata links to use the migrated `kettle-dev`
  GitHub organization.

## [2.0.4] - 2026-06-08

- TAG: [v2.0.4][2.0.4t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Changed

- Retemplated project workflows with the current kettle-jem template and raised
  the runtime `turbo_tests2` dependency floor to v3.1.2.

### Fixed

- `kettle-test` now configures RSpec random ordering so run highlights include
  the randomization seed needed to reproduce order-dependent failures.

## [2.0.3] - 2026-06-02

- TAG: [v2.0.3][2.0.3t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Changed

- Retemplated project files with the current kettle-jem template, including
  refreshed coverage and style dependency floors.
- Updated the runtime `turbo_tests2` dependency to require v3.1.1 or newer.
- Updated to latest versions of other dependencies

### Fixed

- Made the ENV-driven configuration spec explicitly remove nil-valued child
  process overrides so JRuby 9.2 does not inherit `KETTLE_TEST_SILENT=false`.

## [2.0.2] - 2026-06-01

- TAG: [v2.0.2][2.0.2t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Changed

- Retemplated project files with the current kettle-jem template, including the
  StructuredMerge config migration, generated workflow updates, README logo
  refresh, and updated development dependency floors.
- Updated the runtime `turbo_tests2` dependency to require v3.1.0 or newer.

### Fixed

- `kettle-test` now resolves Appraisal gemfiles under `gemfiles/` back to the
  project root before running specs, so coverage and log artifacts stay under
  root-level `coverage/` and `tmp/` instead of being written inside `gemfiles/`.

## [2.0.1] - 2026-05-25

- TAG: [v2.0.1][2.0.1t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Changed

- Refreshed generated project templates and CI workflows.
- Refreshed project templating and generated documentation after the 2.0.0
  release.
- Pruned generated binstubs to the current curated kettle-jem set.
- Updated local modular Gemfile sibling wiring for coverage, documentation, and templating.
- Updated the coverage bundle to require `kettle-soup-cover` 1.1.3 or newer.

### Fixed

- `kettle-test` now invokes `kettle-soup-cover`'s turbo coverage setup and
  cleanup APIs directly around the default `turbo_tests2` runner, so collated
  coverage artifacts are published even when the host Rakefile does not load the
  optional turbo coverage rake tasks.
- `kettle-test --help` now prints usage and exits without creating
  `tmp/kettle-test` logs or invoking the configured test runner.

## [2.0.0] - 2026-05-23

- TAG: [v2.0.0][2.0.0t]
- COVERAGE: 100.00% -- 91/91 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 90.00% documented

### Added

- Added the `kettle-test` executable, which runs RSpec through Bundler, captures
  full output under `tmp/kettle-test/`, and prints a compact failure, seed,
  timing, and coverage summary.
- Added default `kettle/test/rspec` integration coverage for exported RSpec
  helpers and configuration constants.

### Changed

- `kettle-test` now runs specs through `turbo_tests2` by default, with
  `KETTLE_TEST_RUNNER=rspec` available as an opt-out for direct RSpec runs.
- Added `KETTLE_TEST_TURBO_PROCESSES`, `KETTLE_TEST_TURBO_RUNTIME_LOG`, and
  `KETTLE_TEST_TURBO_NICE` controls for the default `turbo_tests2` runner.
- Switched the coverage test stack to `turbo_tests2 ~> 3.0`.
- Migrated local development dependency wiring to the current nomono-based
  modular Gemfile pattern used by the kettle-dev template.
- Refreshed project templating, CI workflows, and release support files from the
  current kettle-jem full template.
- Changed the project license metadata and generated license files to
  `AGPL-3.0-only`.
- Dropped support for Ruby 2.3 because `turbo_tests2` is now a runtime
  dependency and requires Ruby 2.4 or newer.

## [1.0.10] - 2026-02-06

- TAG: [v1.0.10][1.0.10t]
- COVERAGE: 100.00% -- 86/86 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 100.00% documented

### Changed

- Upgraded to [appraisal2 v3.0.1](https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.1)

### Fixed

- removed redundant development dependencies

## [1.0.9] - 2026-02-06

- TAG: [v1.0.9][1.0.9t]
- COVERAGE: 100.00% -- 86/86 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 100.00% documented

### Added

- Document usage of rspec-pending_for

## [1.0.8] - 2026-02-06

- TAG: [v1.0.8][1.0.8t]
- COVERAGE: 100.00% -- 86/86 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 100.00% documented

### Added

- rspec/pending_for made available by default
  - `skip_for` and `pending_for` are now available by default, without needing to explicitly require 'rspec/pending_for'

### Changed

- Updated documentation on hostile takeover of RubyGems
  - https://dev.to/galtzo/hostile-takeover-of-rubygems-my-thoughts-5hlo

## [1.0.7] - 2025-12-06

- TAG: [v1.0.7][1.0.7t]
- COVERAGE: 100.00% -- 84/84 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 100.00% documented

### Added

- traditional `Kettle::Test::VERSION` constant
- make `hide_env` (from rspec-stubbed_env) available by default
- increased documentation to 100%, and added many documentation improvements

## [1.0.6] - 2025-10-21

- TAG: [v1.0.6][1.0.6t]
- COVERAGE: 100.00% -- 83/83 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 94.44% documented

### Added

- more complete usage documentation

### Fixed

- completed change of backports to runtime dependency

## [1.0.5] - 2025-10-20

- TAG: [v1.0.5][1.0.5t]
- COVERAGE: 100.00% -- 83/83 lines in 15 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 15 files
- 94.44% documented

### Added

- runtime dependency on rspec-pending_for

## [1.0.4] - 2025-10-20

- TAG: [v1.0.4][1.0.4t]
- COVERAGE: 100.00% -- 81/81 lines in 13 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 13 files
- 94.44% documented

### Added

- dependency on backports for Ruby 2.3 & 2.4 support
- default config for rspec-pending_for

### Changed

- upgraded kettle-dev to 1.1.34 for development

## [1.0.3] - 2025-08-29

- TAG: [v1.0.3][1.0.3t]
- COVERAGE: 100.00% -- 81/81 lines in 13 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 13 files
- 94.44% documented

### Added

- improved documentation in README.md
- opencollective funding links to README.md

### Changed

- kettle-dev 1.0.18 for development

### Removed

- invalid checksums for old releases

## [1.0.2] - 2025-08-29

- TAG: [v1.0.2][1.0.2t]
- COVERAGE: 100.00% -- 81/81 lines in 13 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 13 files
- 94.44% documented

### Removed

- checksums from packaged gem

### Fixed

- gem packaged without checksums
  - can't be in the packaged gem, since they would change the checksum of the gem itself

### Security

- corrected checksums for the next release (not packaged, only tracked in VCS)

## [1.0.1] - 2025-08-29

- TAG: [v1.0.1][1.0.1t]
- COVERAGE: 100.00% -- 81/81 lines in 13 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 13 files
- 94.44% documented

### Added

- RSpec shared context: "with rake"

### Fixed

- Typos in README.md
- Typos in CHANGELOG.md

## [1.0.0] - 2025-08-22

- TAG: [v1.0.0][1.0.0t]
- COVERAGE: 100.00% -- 69/69 lines in 13 files
- BRANCH COVERAGE: 100.00% -- 2/2 branches in 13 files
- 94.44% documented

### Added

- initial release, with auto-config support for:
  - rspec
  - rspec-block_is_expected
  - rspec-stubbed_env
  - silent_stream
  - timecop-rspec

[Unreleased]: https://github.com/kettle-dev/kettle-test/compare/v2.0.38...HEAD
[2.0.38]: https://github.com/kettle-dev/kettle-test/compare/v2.0.37...v2.0.38
[2.0.38t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.38
[2.0.37]: https://github.com/kettle-dev/kettle-test/compare/v2.0.36...v2.0.37
[2.0.37t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.37
[2.0.36]: https://github.com/kettle-dev/kettle-test/compare/v2.0.35...v2.0.36
[2.0.36t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.36
[2.0.35]: https://github.com/kettle-dev/kettle-test/compare/v2.0.34...v2.0.35
[2.0.35t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.35
[2.0.34]: https://github.com/kettle-dev/kettle-test/compare/v2.0.33...v2.0.34
[2.0.34t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.34
[2.0.33]: https://github.com/kettle-dev/kettle-test/compare/v2.0.32...v2.0.33
[2.0.33t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.33
[2.0.32]: https://github.com/kettle-dev/kettle-test/compare/v2.0.31...v2.0.32
[2.0.32t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.32
[2.0.31]: https://github.com/kettle-dev/kettle-test/compare/v2.0.30...v2.0.31
[2.0.31t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.31
[2.0.30]: https://github.com/kettle-dev/kettle-test/compare/v2.0.29...v2.0.30
[2.0.30t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.30
[2.0.29]: https://github.com/kettle-dev/kettle-test/compare/v2.0.28...v2.0.29
[2.0.29t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.29
[2.0.28]: https://github.com/kettle-dev/kettle-test/compare/v2.0.27...v2.0.28
[2.0.28t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.28
[2.0.27]: https://github.com/kettle-dev/kettle-test/compare/v2.0.26...v2.0.27
[2.0.27t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.27
[2.0.26]: https://github.com/kettle-dev/kettle-test/compare/v2.0.25...v2.0.26
[2.0.26t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.26
[2.0.25]: https://github.com/kettle-dev/kettle-test/compare/v2.0.24...v2.0.25
[2.0.25t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.25
[2.0.24]: https://github.com/kettle-dev/kettle-test/compare/v2.0.23...v2.0.24
[2.0.24t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.24
[2.0.23]: https://github.com/kettle-dev/kettle-test/compare/v2.0.22...v2.0.23
[2.0.23t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.23
[2.0.22]: https://github.com/kettle-dev/kettle-test/compare/v2.0.21...v2.0.22
[2.0.22t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.22
[2.0.21]: https://github.com/kettle-dev/kettle-test/compare/v2.0.20...v2.0.21
[2.0.21t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.21
[2.0.20]: https://github.com/kettle-dev/kettle-test/compare/v2.0.19...v2.0.20
[2.0.20t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.20
[2.0.19]: https://github.com/kettle-dev/kettle-test/compare/v2.0.18...v2.0.19
[2.0.19t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.19
[2.0.18]: https://github.com/kettle-dev/kettle-test/compare/v2.0.17...v2.0.18
[2.0.18t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.18
[2.0.17]: https://github.com/kettle-dev/kettle-test/compare/v2.0.16...v2.0.17
[2.0.17t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.17
[2.0.16]: https://github.com/kettle-dev/kettle-test/compare/v2.0.15...v2.0.16
[2.0.16t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.16
[2.0.15]: https://github.com/kettle-dev/kettle-test/compare/v2.0.14...v2.0.15
[2.0.15t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.15
[2.0.14]: https://github.com/kettle-dev/kettle-test/compare/v2.0.13...v2.0.14
[2.0.14t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.14
[2.0.13]: https://github.com/kettle-dev/kettle-test/compare/v2.0.12...v2.0.13
[2.0.13t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.13
[2.0.12]: https://github.com/kettle-dev/kettle-test/compare/v2.0.11...v2.0.12
[2.0.12t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.12
[2.0.11]: https://github.com/kettle-dev/kettle-test/compare/v2.0.10...v2.0.11
[2.0.11t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.11
[2.0.10]: https://github.com/kettle-dev/kettle-test/compare/v2.0.9...v2.0.10
[2.0.10t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.10
[2.0.9]: https://github.com/kettle-dev/kettle-test/compare/v2.0.8...v2.0.9
[2.0.9t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.9
[2.0.8]: https://github.com/kettle-dev/kettle-test/compare/v2.0.7...v2.0.8
[2.0.8t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.8
[2.0.7]: https://github.com/kettle-dev/kettle-test/compare/v2.0.6...v2.0.7
[2.0.7t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.7
[2.0.6]: https://github.com/kettle-dev/kettle-test/compare/v2.0.5...v2.0.6
[2.0.6t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.6
[2.0.5]: https://github.com/kettle-dev/kettle-test/compare/v2.0.4...v2.0.5
[2.0.5t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.5
[2.0.4]: https://github.com/kettle-dev/kettle-test/compare/v2.0.3...v2.0.4
[2.0.4t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.4
[2.0.3]: https://github.com/kettle-dev/kettle-test/compare/v2.0.2...v2.0.3
[2.0.3t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.3
[2.0.2]: https://github.com/kettle-dev/kettle-test/compare/v2.0.1...v2.0.2
[2.0.2t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.2
[2.0.1]: https://github.com/kettle-dev/kettle-test/compare/v2.0.0...v2.0.1
[2.0.1t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.1
[2.0.0]: https://github.com/kettle-dev/kettle-test/compare/v1.0.10...v2.0.0
[2.0.0t]: https://github.com/kettle-dev/kettle-test/releases/tag/v2.0.0
[1.0.10]: https://github.com/kettle-dev/kettle-test/compare/v1.0.9...v1.0.10
[1.0.10t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.10
[1.0.9]: https://github.com/kettle-dev/kettle-test/compare/v1.0.8...v1.0.9
[1.0.9t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.9
[1.0.8]: https://github.com/kettle-dev/kettle-test/compare/v1.0.7...v1.0.8
[1.0.8t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.8
[1.0.7]: https://github.com/kettle-dev/kettle-test/compare/v1.0.6...v1.0.7
[1.0.7t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.7
[1.0.6]: https://github.com/kettle-dev/kettle-test/compare/v1.0.5...v1.0.6
[1.0.6t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.6
[1.0.5]: https://github.com/kettle-dev/kettle-test/compare/v1.0.4...v1.0.5
[1.0.5t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.5
[1.0.4]: https://github.com/kettle-dev/kettle-test/compare/v1.0.3...v1.0.4
[1.0.4t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.4
[1.0.3]: https://github.com/kettle-dev/kettle-test/compare/v1.0.2...v1.0.3
[1.0.3t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.3
[1.0.2]: https://github.com/kettle-dev/kettle-test/compare/v1.0.1...v1.0.2
[1.0.2t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.2
[1.0.1]: https://github.com/kettle-dev/kettle-test/compare/v1.0.0...v1.0.1
[1.0.1t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.1
[1.0.0]: https://github.com/kettle-dev/kettle-test/compare/baed02cf1ca1e0e8c75c11fd188edaf1a4f5f08b...v1.0.0
[1.0.0t]: https://github.com/kettle-dev/kettle-test/releases/tag/v1.0.0
