# Changelog

All notable changes to **buildlens** are documented in this file.

## [1.0.0] - 2026-12-29

### Added
- Stable `v1.0.0` release of the zero-dependency C++20 CLI and GitHub Action (`analyze`, `diff`, `includes`, and `critical-path`).
- RFC 4180 `--format csv` export across all four subcommands (`analyze`, `diff`, `includes`, and `critical-path`) for spreadsheet and BI dashboard ingestion.
- `--fail-above-ms <N>` CI wall-clock budget gate in `analyze` and `critical-path` modes (exits with status code `2` when active build duration or critical-path floor exceeds `N` ms).
- Unit test suite #12 (CSV formatters and CI budget threshold assertions; 12/12 suites passing).

## [0.9.0] - 2026-12-29

### Added
- Repeatable `--filter <substr>` and `--exclude <substr>` flags across `analyze`, `diff`, and `includes` modes (plus comma-separated `filter` / `exclude` inputs in `action.yml`) for focusing on first-party code and excluding `third_party/` or `_deps/`.
- Live 4-mode GitHub Action self-test (`analyze`, `diff`, `includes`, `critical-path`) in `.github/workflows/ci.yml`.
- Unit test suite #11 (`PathFilter`, 11/11 suites passing).

### Documentation
- Added real-world `nlohmann/json` vs. `fmtlib/fmt` compile-time comparison case study (`docs/case-study-nlohmann-json.md`).

## [0.8.0] - 2026-12-29

### Added
- `buildlens critical-path` subcommand: zero-dependency `build.ninja` DAG parser and cycle-safe longest-path analyzer computing the exact infinite-core minimum build time floor, with text, JSON, and standalone dark-mode `--html <file>` dashboard outputs.
- Exposed `mode: critical-path` (with optional `ninja-path` and `log-path` inputs) in the reusable GitHub Action (`action.yml`).
- Added runnable `examples/build.ninja` fixture and unit test suite #10 (10/10 passing).

## [0.7.1] - 2026-12-28

### Fixed
- Automatic UTF-8 BOM stripping and UTF-16LE/BE decoding across all file parsers (`ninja_log_parser`, `time_trace_parser`, `compiler_report_parser`, and `include_graph`), fixing Windows PowerShell `>` / `2>` redirected MSVC `/Bt+` and GCC `-ftime-report` logs.

### Documentation
- Added real-world `fmtlib/fmt` case study (`docs/case-study-fmt.md`) with include-graph blast-radius HTML dashboard preview.

## [0.7.0] - 2026-12-28

### Added
- Sweep-line **Serial Bottleneck** analysis identifying targets running alone (parallelism == 1) and starving CPU cores, reported in text and JSON outputs.
- **Perfetto / Chrome Tracing** timeline export (`--chrome-trace <file>`) with greedy worker-lane packing for `ui.perfetto.dev` and `chrome://tracing`.
- Native GitHub Actions workflow annotations (`--format github`) emitting `::notice::` and `::warning::` commands in `analyze` and `diff` modes.
- `packaging/sync_version.py` helper to keep Homebrew, Scoop, and vcpkg manifests synced with release `SHA256SUMS.txt`.

## [0.6.0] - 2026-12-28

### Added
- Standalone dark-mode `--html <file>` dashboards for both `buildlens diff` (red/green regression & improvement bars) and `buildlens includes` (blast-radius & transitive-bloat bars).
- Live GitHub Actions Marketplace badge in `README.md` (`buildlens-c-build-analyzer`).

### Fixed
- Shortened `action.yml` description under 125 characters for GitHub Actions Marketplace compliance.

## [0.5.0] - 2026-12-28

### Added
- Reusable composite GitHub Action (`action.yml`) supporting `analyze`, `diff` (with `fail-on-regression`), and `includes` modes across Linux, macOS, and Windows runners, with automatic PR comments and Job Summaries.
- CMake `install()` targets plus Homebrew (`packaging/homebrew/buildlens.rb`), Scoop (`packaging/scoop/buildlens.json`), and vcpkg (`packaging/vcpkg/`) packaging manifests.
- Full-height dark-mode HTML dashboard preview screenshot in `README.md`.

## [0.4.0] - 2026-12-24

### Added
- `buildlens includes <compile_commands.json|dir>` subcommand for zero-dependency `compile_commands.json` include-graph fan-out analysis.
- Ranks headers by **rebuild blast radius** (% of translation units transitively affected) and **transitive include bloat**, with text bar-chart and JSON (`--format json`) output.
- Runnable sample fixture under `examples/include_demo/` and unit tests covering `command` strings, `arguments` arrays, and recursive `#include` resolution.

### Changed
- Split macOS CI into a dedicated `.github/workflows/macos-ci.yml` workflow so the primary `CI` badge stays reliable across Ubuntu and Windows.

## [0.3.0] - 2026-12-23

### Added
- MSVC `/Bt+` parser (`c1xx.dll`, `c2.dll`, `link.exe`) with per-file duration aggregation.
- GCC `-ftime-report` phase breakdown parser (parsing, template instantiation, optimization/codegen).
- `slowest_phases` section across terminal bar charts, JSON (`--format json`), and standalone HTML reports.
- Automatic `.log` and `.txt` compiler report detection in both single-file and directory scan modes.
- Daily scheduled CI workflow (`0 6 * * *` UTC) and manual `workflow_dispatch` trigger.

## [0.2.0] - 2026-12-23

### Added
- `buildlens diff <before> <after>` subcommand to compare two builds (`.ninja_log` files or build directories) and surface top target regressions and improvements.
- `--fail-on-regression <pct>` flag for CI build-time regression gating (exits with code `2` when wall-clock regression exceeds the threshold).
- `--threshold-ms <N>` flag to filter out noise in diff reports.
- JSON output support for `buildlens diff` (`--format json`).
- Unit tests for build diffing and sample comparison fixture (`examples/sample_after.ninja_log`).

## [0.1.0] - 2026-12-23

### Added
- Initial zero-dependency C++20 implementation of `buildlens`.
- Ninja `.ninja_log` (v5/v6) parser with incremental rebuild deduplication and active wall-clock interval merging.
- Clang `-ftime-trace` JSON parser for `#include` header and template instantiation aggregation.
- Terminal bar-chart reporter, JSON exporter (`--format json`), and standalone dark-mode HTML report generator (`--html <file>`).
- Cross-platform GitHub Actions CI and automated Release workflow for Linux, macOS, and Windows binaries.
