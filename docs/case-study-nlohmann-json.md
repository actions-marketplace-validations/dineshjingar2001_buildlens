# Case Study: `nlohmann/json` vs. `fmtlib/fmt` with `buildlens`

Following up on our [`fmtlib/fmt` case study](case-study-fmt.md) (which is famously engineered for fast compile times), we ran **`buildlens v0.8.0`** on [`nlohmann/json`](https://github.com/nlohmann/json) — one of the most popular header-heavy C++ libraries — to compare how a front-end-heavy header library contrasts with `fmt` under `g++ -std=c++20 -O2`.

![nlohmann/json GCC -ftime-report Dashboard](case-study-nlohmann-json.png)

## Side-by-Side Comparison (`fmtlib/fmt` vs. `nlohmann/json`)

| Metric (`buildlens v0.8.0`, `g++ -std=c++20 -O2`) | `fmtlib/fmt` | `nlohmann/json` |
| --- | --- | --- |
| **Include-graph density** | 143 edges (34 TUs, 117 headers) | **926 edges** (40 TUs, 181 headers — **6.5x denser**) |
| **Heaviest library header (transitive includes)** | `include/fmt/std.h` (**54** transitive) | `include/nlohmann/json_view.hpp` (**144** transitive — **2.7x heavier**) |
| **Top library header blast radius** | `include/fmt/core.h` — 94% (32/34 TUs) | `include/nlohmann/json.hpp` — **98%** (39/40 TUs) |
| **#1 GCC Compiler Phase (2 TUs)** | `phase opt and generate` (7.64s — back-end) | **`phase parsing` (6.51s) + `preprocessing` (4.38s)** (front-end dominated) |
| **Template instantiation (2 TUs)** | `1.13s` (full `format.cc` + `os.cc`) | **`1.84s`** (just two 10-line TUs!) |
| **Overload resolution (2 TUs)** | `530ms` | **`960ms`** (+81%) |

## 1. GCC `-ftime-report` Breakdown (Two Tiny 10-Line TUs)

Compiling two minimal 10-line `.cpp` files including `<nlohmann/json.hpp>` with `g++ -std=c++20 -O2 -Isingle_include -ftime-report` and running `buildlens`:

```text
Top Compiler Phases (GCC -ftime-report / MSVC /Bt+):
   1. [####################]     6.51s (2x)  GCC: phase parsing
   2. [#############.......]     4.38s (2x)  GCC: preprocessing
   3. [############........]     3.89s (2x)  GCC: phase opt and generate
   4. [########............]     2.72s (2x)  GCC: callgraph functions expansion
   5. [######..............]     1.84s (2x)  GCC: template instantiation
   6. [####................]     1.21s (2x)  GCC: phase lang. deferred
   7. [###.................]     1.00s (2x)  GCC: callgraph ipa passes
   8. [###.................]   960.0ms (2x)  GCC: |overload resolution
   9. [##..................]   540.0ms (2x)  GCC: |name lookup
  10. [#...................]   440.0ms (2x)  GCC: parser inl. meth. body
```

**Takeaway:** Unlike `fmt` (where back-end optimization leads and parsing is balanced), compiling `nlohmann/json` is overwhelmingly **front-end dominated** (`6.51s` parsing + `4.38s` preprocessing + `1.84s` template instantiation + `960ms` overload resolution) — even for trivial 10-line files. Keeping `<nlohmann/json.hpp>` out of shared headers (or using `<nlohmann/json_fwd.hpp>` in headers) yields massive compile-time wins.

## 2. Include-Graph Fan-Out (40 Test TUs, 181 Unique Headers, 926 Edges)

```text
=== buildlens Include-Graph Fan-Out Report ===

Summary:
  Translation units : 40
  Unique headers    : 181
  Include edges     : 926

Top Highest Blast-Radius Headers (Included By Most TUs):
   1. [####################]   40/40 (100%)  <cstdint>
   2. [####################]   40/40 (100%)  <vector>
   3. [####################]   39/40 ( 98%)  include/nlohmann/json.hpp
   4. [####################]   39/40 ( 98%)  include/nlohmann/json_literals.hpp

Top Heaviest Headers (Most Transitive Includes):
   1. [####################]  146 transitive (6 direct)   tests/src/json_view_test_helpers.hpp
   2. [####################]  144 transitive (37 direct)  include/nlohmann/json_view.hpp
   3. [###################.]  140 transitive (5 direct)   tests/src/bjdata_round_trip.hpp
   4. [##################..]  131 transitive (20 direct)  include/nlohmann/detail/view/edit.hpp
```
