# Case Study: Analyzing `fmtlib/fmt` with `buildlens`

To test **buildlens v0.7.0** on a real, widely used modern C++ codebase, we ran both `buildlens includes` and GCC `-ftime-report` phase analysis on [`fmtlib/fmt`](https://github.com/fmtlib/fmt) (34 translation units across `src/` and `test/`).

![fmtlib/fmt Include-Graph Fan-Out Dashboard](case-study-fmt-includes.png)

## 1. Include-Graph Fan-Out & Rebuild Blast Radius

Running `buildlens includes compile_commands.json --top 10 --html fmt_includes.html` across all 34 translation units mapped **117 unique headers** and **143 include edges**:

```text
=== buildlens Include-Graph Fan-Out Report ===

Summary:
  Translation units : 34
  Unique headers    : 117
  Include edges     : 143

Top Highest Blast-Radius Headers (Included By Most TUs):
   1. [####################]   32/34 ( 94%)  include/fmt/core.h
   2. [####################]   32/34 ( 94%)  include/fmt/format-inl.h
   3. [####################]   32/34 ( 94%)  include/fmt/format.h
   4. [####################]   32/34 ( 94%)  <algorithm>
   5. [####################]   32/34 ( 94%)  <arm_neon.h>

Top Heaviest Headers (Most Transitive Includes):
   1. [####################]   54 transitive (20 direct)  include/fmt/std.h
   2. [################....]   44 transitive (6 direct)   include/fmt/xchar.h
   3. [###############.....]   40 transitive (8 direct)   src/os.cc
   4. [##############......]   37 transitive (5 direct)   include/fmt/ostream.h
   5. [#############.......]   36 transitive (5 direct)   test/gtest-extra.h
```

**Takeaways:**
- Editing `include/fmt/core.h`, `format.h`, or `format-inl.h` triggers a **94% rebuild** (32 of 34 TUs).
- `include/fmt/std.h` pulls in **54 transitive headers** (20 direct)—nearly double `include/fmt/ranges.h` (32 transitive)—making it the heaviest optional header to avoid including in shared project headers.

## 2. GCC `-ftime-report` Compiler Phase Breakdown

Compiling `src/format.cc` and `src/os.cc` with `g++ -std=c++20 -O2 -ftime-report` and running `buildlens buildlens_logs --top 10`:

```text
Top Compiler Phases (GCC -ftime-report / MSVC /Bt+):
   1. [####################]     7.64s (2x)  GCC: phase opt and generate
   2. [###################.]     7.33s (2x)  GCC: phase parsing
   3. [################....]     6.21s (2x)  GCC: callgraph functions expansion
   4. [##########..........]     3.71s (2x)  GCC: preprocessing
   5. [###.................]     1.31s (2x)  GCC: parser (global)
   6. [###.................]     1.22s (2x)  GCC: callgraph ipa passes
   7. [###.................]     1.13s (2x)  GCC: template instantiation
   8. [##..................]   800.0ms (2x)  GCC: parser inl. func. body
   9. [##..................]   740.0ms (2x)  GCC: phase lang. deferred
  10. [#...................]   530.0ms (2x)  GCC: |overload resolution
```

**Takeaways:**
- At `-O2`, back-end optimization & code generation (`7.64s`, mostly `callgraph functions expansion` at `6.21s`) and front-end parsing (`7.33s`, including `3.71s` preprocessing) split compile time nearly evenly.
- Template instantiation (`1.13s`) and overload resolution (`530ms`) are kept remarkably lean for a modern C++20 formatting library.

## Reproduce It Yourself

```bash
git clone --depth 1 https://github.com/fmtlib/fmt.git
cd fmt
cmake -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
buildlens includes build/compile_commands.json --html fmt_includes.html
```
