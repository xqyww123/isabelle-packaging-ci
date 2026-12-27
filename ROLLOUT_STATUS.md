# conda rollout — where we are

How to release: the SKILL conda-release (`.claude/skills/conda-release/SKILL.md`). Rules for
package and workflow authors: `PACKAGING_RULES.md`. Channel operations: `CHANNEL_OPERATIONS.md`.
This file holds the **current state and the decisions already made**, so a fresh session can
resume without re-litigating anything.

Last updated: 2026-12-27 (UTC) — `isabelle-rpc` 0.8.1 and `isabelle-minilang` 0.7.2 (both build 0), after
`isabelle-rpc` 0.8.0 and `isabelle-semantic-embedding` 0.9.0 on 2026-12-26: experiences declared in a theory
(Isabelle_RPC's attributes `formalization_experience` and `proof_experience`; Semantic_Embedding's
`ai-artifacts/DECLARED_EXPERIENCE_PLAN.md`).
- `isabelle-rpc` 0.8.0, tag `v0.8.0` = 54c5960, release run 51946881224 (dry run 51946569528).
- `isabelle-semantic-embedding` 0.9.0, five subdirs, tag `v0.9.0` = 05054a4, release run 51960293392 (dry run
  51957998103). Its first attempt lost its osx-arm64 leg to a macos-15 runner GitHub never assigned, and its failed
  jobs were re-run. It requires `isabelle-rpc >=0.8.0` and `isabelle-performant-ml >=0.3.1,<0.4.0`. Run constraints:
  `isabelle-minilang >=0.7.2` (the engine asks the callbacks of declared experiences at every experience search and
  write, and an older AoA answers "Unknown callback") and `isabelle-semantic-data >2026.12.13.1540`.
- `isabelle-minilang` 0.7.2's first dry run (51964741528, on 979c937) failed in Minilang_AoA:
  `Context_Callbacks.mk_thm_scope_filter`, which its ML has called since Isa-Mini c0826ce, had never been committed
  to Isabelle_RPC. Isabelle_RPC e758b02 commits it, released as `isabelle-rpc` 0.8.1, tag `v0.8.1` = e42fd2d,
  release run 52093042231 (dry run 52092729974).
- `isabelle-minilang` 0.7.2, tag `v0.7.2` = Isa-Mini d11fdc9, release run 52095524647 (dry run 52094941373). It
  requires `isabelle >=2026,<2026.1`, `auto-sledgehammer >=0.3.3,<0.4.0`, `isabelle-rpc >=0.8.1` and
  `isabelle-semantic-embedding >=0.9.0`. Publish green, smoke green on ubuntu and windows.

`download-counter.py check` printed nothing for the three repositories. Direct dependents not released:
`isabelle-ai` 0.3.1 (`isabelle-minilang >=0.7.1`) and `isabelle-semantic-data` 2026.12.15.1741
(`isabelle-semantic-embedding >=0.8.0`, `isabelle-minilang >=0.6.0`), both of which accept the new versions.

Before that, 2026-12-26 (UTC) — `isabelle-default-fact-qualifiers` 2026.0.4 and `isabelle-global-form` 2026.0.5 (both
build `Isabelle2026_0`, pin `isabelle ==2026 1`; release tags `Isabelle2026/default_fact_qualifiers/4` and
`Isabelle2026/global_form/5`), by one batch of the patch tool's `release-features.yml` (run 51894138804; dry run
51891468000; both with `tool_ref` 7e0be7b, reusing isabelle-patch-control 1.1.2). Each ships the patch files of its version before:
default-fact-qualifiers 2026.0.4 pins `isabelle-sledgehammer-fact-trigger` 2026.0.6, global-form 2026.0.5 pins
default-fact-qualifiers 2026.0.4, so that installing either brings the tactic provers' fix of 2026.0.6. Round trip
green; sessions and accept green on linux-64, linux-aarch64 and win-64; smoke green on linux-64 and win-64. No other
package on the channel depends on the three.

Before that, 2026-12-25 (UTC) — `isabelle-sledgehammer-fact-trigger` 2026.0.6 (build `Isabelle2026_0`, pins
`isabelle ==2026 1`; release tag `Isabelle2026/sledgehammer_fact_trigger/6`), alone, by one batch of the patch tool's
`release-features.yml` (run 51810403868; dry run 51808347296; both with `tool_ref` 7e0be7b, reusing
isabelle-patch-control 1.1.2). Against 2026.0.5 one function changes: Sledgehammer's tactic provers read the name of
an unnamed fact like any other name, so such a fact with schematic variables no longer makes them give up. Round trip
green; sessions and accept green on linux-64, linux-aarch64 and win-64; smoke green on linux-64 and win-64. Direct
dependent not released then: `isabelle-default-fact-qualifiers` 2026.0.3, which pins 2026.0.5 (and through it
`isabelle-global-form` 2026.0.4); the entry above releases them.

Before that, 2026-12-24 — `isabelle-patch-control` 1.1.2, alone, by one batch of the patch tool's
`release-features.yml` (run 51587798759; dry run 51584467279; both with `tool_ref` 7e0be7b; the batch's only
feature, `isabelle-bash-process-kill-on-close` 2026.0.2, reused). Code unchanged from 1.1.1; its AGENTS.md no
longer reads exit 0 after `apply`/`unapply` as "applied", and has an AI agent ask the user before a reinstall
of `isabelle` that a "could not be fully undone" message asks for.

Before that, 2026-12-24 — `isabelle-performant-ml` 0.3.1 (build 0), tag `v0.3.1` = 48148fa: adds
`@{optional_feature}`, `Show_Term_Bindings` (on by default) and `Roundtrip_Syntax`. Release run 51555407574
(dry run 51550786572, whose first attempt lost its x86_64-darwin leg to a macos-15-intel runner GitHub never
assigned and was re-run; an earlier dry run, 51548856542, refused Readme.md and SKILL.md differing, which 48148fa
fixed). Then `auto-sledgehammer` 0.3.3 (build 0), tag `v0.3.3` = a2c1b5b: one proof-replay mechanism
(`lookup_cached_proof`, `replay_record`, `store_file`, `append_store_file`, the method `stored_proof`); its floor on
performant-ml moves to `>=0.3.1,<0.4.0`, for `@{optional_feature}` (its first dry run, 51544919036, against 0.3.0,
failed with "Undefined ML antiquotation"). Release run 51559205739 (dry run 51558773272). Direct dependents not
released: `isabelle-rpc` 0.7.0 (performant-ml `>=0.3.0,<0.4.0`) and `isabelle-minilang` 0.7.1 (auto-sledgehammer
`>=0.3.2,<0.4.0`), whose ML uses nothing 0.3.3 removed.

Before that, 2026-12-24 — `isabelle-bash-process-kill-on-close` 2026.0.2 (new, build `Isabelle2026_0`, pins
`isabelle ==2026 1`) with `isabelle-patch-control` 1.1.1, by one batch of the patch tool's `release-features.yml`
(run 51547932985; dry run 51545042392; both with `tool_ref` 5e5cc5e). The feature's release 1 was tagged but never
published: its README did not yet say that on Windows the jar cannot be recompiled while an Isabelle program runs.
Before it, `isabelle-mcp` 0.7.2 (launch runs `isabelle scala_build` alone first, so a stale jar no longer fails it)
and 0.7.3 (a failed scala_build or components call is reported with Isabelle's own output only), each on the
channel and on PyPI.

Before that, 2026-12-24 — six feature packages for `isabelle` 2026 build 1, by one batch of the patch tool's
`release-features.yml` (run 51517523149; dry run 51513265739; both with `tool_ref` c1cd5d6, reusing
isabelle-patch-control 1.1.0): `isabelle-dynamic-dispatcher` 2026.0.2 (new), `isabelle-fast-abbrev-printing` 2026.0.3,
`isabelle-try0-interrupt-fix` 2026.0.1 (new), `isabelle-sledgehammer-fact-trigger` 2026.0.5,
`isabelle-default-fact-qualifiers` 2026.0.3 (new) and `isabelle-global-form` 2026.0.4 (new), all build `Isabelle2026_0`.
Sessions, accept and smoke green on linux-64, linux-aarch64 and win-64. sledgehammer_fact_trigger 2026.0.4 was never
published: HOL did not compile on linux-aarch64 (Poly/ML 5.9.2's Arm64 register allocator, polyml#277); 2026.0.5 binds
MePo's pair before the comparison. No other package on the channel depends on the six.

Before that, 2026-12-24 — `isabelle` 2026 build 1, which requires `python >=3.12` (release.yml run 51377228461,
rehearsal ci.yml 51357704306, both on ff4a01c), and the three feature packages re-released for it, build
`Isabelle2026_1`: `isabelle-bicompose-rename-fix` 2026.0.2, `isabelle-fast-abbrev-printing` 2026.0.2,
`isabelle-sledgehammer-fact-trigger` 2026.0.3 (release-features run 51403177717; rehearsals 51367667444 against the
CI artifact and 51396859316 against the channel, all on d5a52ed, reusing isabelle-patch-control 1.1.0). Then build 0
in all five subdirs and the six feature builds pinned to it were deleted in one sweep ("Deletion log"). Why: conda's
default solver since 26.10 (conda-rattler-solver) replaced python 3.15 with 1.6 on a removal under build 0's bare
`python`, after which feature installs failed; an `isabelle` brought in by a component fell back to build 0 while it
stayed on the channel. Plan: `ai-artifacts/PYTHON_FLOOR_PLAN.md`.

Before that, 2026-12-16 — `isabelle-ai` 0.3.1 (build 0), the metapackage for Isabelle2026, by one dispatch of
`release-isabelle-ai.yml` (run 49771618830, dry run 49766117396, both on 6343a2c). Its floors, the channel's newest:
`isabelle-minilang >=0.7.1`, `isabelle-mcp >=0.7.1`, `isabelle-semantic-data >=2026.12.15.1741`. The build's test
environment resolved isabelle 2026, isabelle-rpc 0.7.0, isabelle-semantic-embedding 0.8.0, auto-sledgehammer 0.3.2
and isabelle-afp 2026.10.26, and imported IsaMini, IsaMini.AoA and isabelle_mcp. Publish and smoke green.
`download-counter.py check` printed nothing. No package on the channel depends on `isabelle-ai`.

Before that, 2026-12-16 — `isabelle-minilang` 0.7.1 (build 0), its first release on Isabelle2026, tag
`v0.7.1` = Isa-Mini c6c9121. It requires `isabelle >=2026,<2026.1`, `auto-sledgehammer >=0.3.2,<0.4.0`,
`isabelle-rpc >=0.7.0` and `isabelle-semantic-embedding >=0.7.0`. Release run 49716439494 (dry run
49715639819, whose verify installed auto-sledgehammer 0.3.2, isabelle-rpc 0.7.0, isabelle-semantic-embedding
0.8.0 and isabelle-performant-ml 0.3.0 from the channel, built Auto_Sledgehammer, Minilang and Minilang_AoA, and
imported IsaMini.AoA). Publish green, smoke green on ubuntu and windows. Before it, AoA's suite ran on cslh19
from the same sources and the channel's combination, with `isabelle-semantic-data` 2026.12.15.1741 as the
system DB. `download-counter.py check` printed nothing. PyPI `IsaMini` stays at 0.5.0. Dependents on the
channel: `isabelle-ai` 0.2.0 and 0.3.0 (minilang `>=0.6.0` / `>=0.7.0`, no `isabelle` bound of their own),
which an Isabelle2026 environment can now solve with 0.7.1; `isabelle-semantic-data` (run_constraints
minilang `>=0.6.0`).

Before that, 2026-12-16 — `isabelle-semantic-data` and `isabelle-semantic-data-vec-afp` 2026.12.15.1741 (build
0), released together by one dispatch of `release-semantic-db.yml` (run 49705612777, dry run 49703526766), from files
built on cslh19 by Semantic_Embedding's `RELEASE.md` and uploaded to the HF dataset. The data package holds all 1.54M
records of Isabelle2026's generation (the 2025-2 generation is no longer shipped) and the vectors of Isabelle's own
libraries, 1.41 GB; the AFP's vectors are the add-on, 8.99 GB, which needs the data package `==` its version. Smoke:
installed both from conda-ci, the library found the system DB and read a vector of the add-on. `download-counter.py
check` printed nothing. Dependents on the channel: `isabelle-ai` 0.2.0 and 0.3.0 (floors `>=2026.7.26`,
`>=2026.10.9`), which take the new data package but not the add-on.

Before that, 2026-12-15 — `isabelle-semantic-embedding` 0.8.0 (build 0, five subdirs, tag `v0.8.0` =
135e57b, run 49572068666, dry run 49564064760): the AFP's embedding vectors become a package of their
own, `isabelle-semantic-data-vec-afp` (plan `ai-artifacts/AFP_VECTORS_PACKAGE_PLAN.md` in
Semantic_Embedding); 0.8.0 reads it and exports both data packages. Bounds and run constraints as in
0.7.0. Both runs waited for macOS arm64 runners, which GitHub was short of ("not acquired by Runner"),
and passed on attempt 2 and 5. `download-counter.py check` printed nothing. Dependents on the channel:
isabelle-minilang 0.6.0 and 0.7.0 (`>=0.3.0`, `>=0.5.0`). Its wheels run 49572067938 failed for the same
shortage; it only serves PyPI, which is left for now.

Before that, 2026-12-15 — `isabelle-afp` 2026.10.26 (build 0): the AFP afp-2026-10-26 with the
local patch, byte for byte the tree the semantic database was built from, sources only, registered
as a component (`isabelle >=2026,<2026.1`). Recipe `conda/third-party/isabelle-afp/`, workflow
`release-isabelle-afp.yml` (dispatch-only; the recipe fixes version and build number). Release run
49500884485 at d3fc7b6, after dry run 49499531322; on ubuntu and windows both checked the tree
digest, the registration, `AFP` inside the package, the structure of all sessions, a build of
GoedelGod, and a pre-unlink that takes away exactly its 1,074 sessions. `download-counter.py check`
printed nothing. No package on the channel depends on it yet; the next `isabelle-semantic-data`
will (`isabelle-afp ==2026.10.26`).

Before that, 2026-12-15 — `isabelle-rpc` 0.7.0 (build 0, tag `v0.7.0` = baa2efc, run 49464613276,
dry run 49464282402) and `isabelle-semantic-embedding` 0.7.0 (build 0, five subdirs, tag `v0.7.0` =
34d04d6, run 49468450964, dry run 49466890110): keys count the theories of sort classes (snapshot
format "3"). semantic-embedding 0.7.0 requires `isabelle-rpc >=0.7.0`. Run constraints: rpc 0.7.0
`isabelle-semantic-embedding >=0.7.0`, semantic-embedding 0.7.0 `isabelle-semantic-data
>2026.12.13.1540`. semantic-embedding's PyPI publish (wheels run 49468450702) waits at its approval
gate, unapproved (owner: leave PyPI for now).

Before that, 2026-12-13 — auto-sledgehammer 0.3.2 (build 0), tag `v0.3.2` = a47d2fc. It adds
`Phi_Sledgehammer_Solver.with_concept_cache` (ecc0b91), which Isa-Mini's main calls since 4b7e655,
and carries the other commits since 0.3.1 (006e5a8, 83c6707, d840b9a, 7e9ad4c, bfa23a2, e2758ff).
Bounds unchanged: `isabelle >=2026,<2026.1`, `isabelle-performant-ml >=0.3.0,<0.4.0`. Release run
49145944518 (dry run 49116351494, whose verify installed performant-ml 0.3.0 from the channel and
built Auto_Sledgehammer). Publish green, smoke green on ubuntu and windows. `download-counter.py
check` printed nothing. Dependents on the channel: isabelle-minilang 0.6.0 and 0.7.0, both for
Isabelle2025-2 (caps `<0.2.0` and `<0.3.0`), so neither takes 0.3.2.

Before that, 2026-12-13 — `isabelle-semantic-embedding` 0.6.0 (build 0, five subdirs) and
`isabelle-semantic-data` 2026.12.13.1540 (build 0), the first of both on Isabelle2026.
0.6.0 requires `isabelle >=2026,<2026.1`, `isabelle-rpc >=0.6.0` and `isabelle-performant-ml
>=0.3.0,<0.4.0`; tag `v0.6.0` = 6034a9d. Its dry run 49114286002 passed on attempt 2 (attempt 1's
universal2 natives failed the timing test `test_the_kernel_releases_the_gil`, unchanged since 0.5.0).
The tag run 49115827591 built and verified everything, but its publish job died before uploading:
`ubuntu-latest` is now the ubuntu-26.04 image, which has no preinstalled Miniconda and no `$CONDA`.
Fixed in this repository's `publish-conda.yml` (c9e2986: setup-miniconda installs Miniforge); the new
run 49124525318 on the tag published (verify green on linux-64, linux-aarch64 and win-64). `build.yml` (the `isabelle`
package) and `component-win-hooks-probe.yml` still use the preinstalled `$CONDA` on `ubuntu-latest`
and would fail the same way. The tag's PyPI run (wheels.yml 49115827539) waits at its approval gate,
left unapproved: PyPI stays at 0.2.0. The data package holds the semantic DB after the Isabelle2026
migration, two generations (Isabelle2026 and 2025-2, `prune --keep 2`), 3,002,600 exported records;
`.conda` 20,087,222,641 bytes, built on cslh19 from the Hugging Face snapshot and dispatched as
`prebuilt` (run 49133628059: publish and smoke green). Its run dependency moved from
`isabelle-semantic-embedding >=0.3.0` to `>=0.6.0` (owner, 2026-12-13), so an Isabelle2025-2
environment keeps 2026.10.09.0024. `download-counter.py check` printed nothing for either. Direct
dependents on the channel, not released: `isabelle-ai` 0.2.0 and 0.3.0 (semantic-data `>=2026.7.26` /
`>=2026.10.9`) and `isabelle-minilang` 0.6.0 and 0.7.0 (semantic-embedding `>=0.3.0` / `>=0.5.0`,
`isabelle >=2025.2,<2025.3`); by their requirements no solve pairs them with 0.6.0 or with the new
data, and an isabelle-minilang for Isabelle2026 is the next release that needs both.

Before that, 2026-11-11 — `isabelle-sledgehammer-fact-trigger` 2026.0.3 (build `Isabelle2026_0`,
release tag `Isabelle2026/sledgehammer_fact_trigger/3`) and `isabelle-patch-control` 1.1.0 (build
`pyh4616a5c_0`), published in one batch. The feature release collects every place found where
Sledgehammer or Metis wrote a fact reference as text that Isar does not read back as that fact:
the names Sledgehammer gives to the facts listed in its invocation (several attributes, a
selection like `foo(3-, 1)`, literal facts), the name of an instantiated induction rule, the names
Metis gives to the theorems of an argument and to `using` facts, and the literal facts `try0`
prints. It newly patches `src/HOL/Tools/Metis/metis_tactic.ML` (seven patched files now); the
theorems of a listed multi-theorem fact now reach the provers in the written order, not reversed.
Its package requires `isabelle-patch-control >=1.1,<2` (rendered by the tool 1.1.0; 2026.0.1 and
2026.0.2 require `>=1.0,<2`); the other dependencies and the license are unchanged. The tool 1.1.0
(a feature built directly on several feature packages; `features` input words of the form
`<GitHub repository>@<release tag>`; no table of features in the workflow) had not been published
before: the batch of default_fact_qualifiers that was to carry it was cancelled, and the owner
ordered this batch to publish it. Release run 43119657199 of commit 259b90d, dry run 43112498412
of the same commit. Publish green, smoke green on ubuntu and windows. `download-counter.py check`
printed nothing. 2026.0.1 and 2026.0.2 stay on the channel. No package on the channel depends on
the feature; light_locale and default_fact_qualifiers name it as base on Isabelle2026.
default_fact_qualifiers has merged release 3 (its branch at e0b9191) but is not released on it:
its tag `Isabelle2026/default_fact_qualifiers/1` is built on release 2 and was never published.

Before that, 2026-11-11 — `isabelle-sledgehammer-fact-trigger` 2026.0.2 (build `Isabelle2026_0`,
release tag `Isabelle2026/sledgehammer_fact_trigger/2`), a fix of 2026.0.1 found by a second code
review: `try0`, and so Sledgehammer's tactic provers, printed each attribute of a fact in its own
brackets (`foo["of" x]["OF" bar]`) and the anonymous fact `[[a]]` as `[a]`, neither of which Isar
parses; now all attributes form one list. Only `src/HOL/Tools/try0_util.ML` differs from 2026.0.1;
the README also says more exactly what a trigger receives. Same dependencies and license. Released
alone by the patch tool's `release-features.yml`, the tool 1.0.1 reused: release run 42988196693
of commit 84e1d60, dry run 42986040102. Publish green, smoke green on ubuntu and windows.
`download-counter.py check` printed nothing. 2026.0.1 stays on the channel. No package on the
channel depends on either; light_locale and default_fact_qualifiers name the feature as base on
Isabelle2026.

Before that, 2026-11-11 — `isabelle-sledgehammer-fact-trigger` 2026.0.1 (build `Isabelle2026_0`,
release tag `Isabelle2026/sledgehammer_fact_trigger/1`), a new feature package: fact triggers for
Sledgehammer's relevance filter MePo (`Sledgehammer_MePo.add_trigger`), which generate candidate
facts named by Isar fact expressions while MePo iterates; also, Sledgehammer's tactic provers accept
fact names with attributes, and `try0` prints nested attributes and quoted fact names as text that
Isar parses. Isabelle2026 only; built on `isabelle-fast-abbrev-printing` (`==2026.0.2`); license
BSD-3-Clause. Released alone by the patch tool's `release-features.yml`, the tool 1.0.1 reused:
release run 42967653920 of commit 84e1d60 (which adds the feature's row to the workflow's table),
dry run 42965742154 of the same commit. Publish green, smoke green on ubuntu and windows.
`download-counter.py check` printed nothing. No package on the channel depends on it yet;
light_locale and default_fact_qualifiers name it as base on Isabelle2026.

Before that, 2026-11-11 — auto-sledgehammer 0.3.1 (build 0). Its cap on performant-ml moved to
`isabelle-performant-ml >=0.3.0,<0.4.0` (ba66a81): 0.3.0 only adds to the library and the session
uses none of it, so the cap was the whole port; `isabelle >=2026,<2026.1` is unchanged. Also in it:
raw_sledgehammer re-raises a non-interrupt failure of the sledgehammer arm instead of hiding it
behind the generic failure message (2ccead2). Release run 42960854103 of commit d3a7b0d (dry run
42960476817, whose verify installed performant-ml 0.3.0 from the channel and built
Auto_Sledgehammer). Publish green, smoke green on ubuntu and windows. `download-counter.py check`
printed nothing. Dependents on the channel: isabelle-minilang 0.6.0 and 0.7.0, both for
Isabelle2025-2 (caps `<0.2.0` and `<0.3.0`), so neither takes 0.3.1. auto-sledgehammer and
isabelle-rpc 0.6.0 now require the same performant-ml series (0.3.x).

Before that, 2026-11-11 — `isabelle-fast-abbrev-printing` 2026.0.2 (build `Isabelle2026_0`,
release tag `Isabelle2026/fast_abbrev_printing/2`), the feature's first package on the channel (its
release 1 was never published): Pure keeps the reverted abbreviations on iNet and
`contract_abbrevs` retrieves by matching, so printing in big locale contexts is many times faster
with the same text. Isabelle2026 only; built on `isabelle-bicompose-rename-fix` (`==2026.0.2`);
license BSD-3-Clause (its `tools/license.txt`; isabelle-base-features' `LICENSE`). Released alone by
the patch tool's `release-features.yml`, the tool 1.0.1 reused: release run 42956090557 of commit
3d3b4e7, whose sessions and accept jobs run on linux-64, linux-aarch64 and win-64 only (macOS
dropped on the owner's order); its dry run 42944009866 of 1ee67e8 was green on every job but the
osx-64 sessions leg, cancelled on the owner's order after 30 minutes. Publish green, smoke green on
ubuntu and windows. `download-counter.py check` printed nothing. No package on the channel depends
on it yet.

Before that, 2026-11-09 — isabelle-performant-ml 0.3.0 (build 0) and isabelle-rpc 0.6.0
(build 0). Theory_Hash moved from Isabelle_RPC to Performant_Isabelle_ML, computed natively by a
streaming XXH3 128-bit (XXHash, the native library's new `xxhash.c`), every hash the same bit for
bit; `Theory.resolve_theory`; the native library's self-test and the verify job now run on all five
platforms. isabelle-rpc 0.6.0 keeps `Theory_Hash_Store` and the two callbacks, drops the Python
`xxhash128_theory` and python-xxhash, and carries PIDE_Loader (59397ad). Requirements:
isabelle-performant-ml `isabelle >=2026,<2026.1`; isabelle-rpc 0.6.0 `isabelle >=2026,<2026.1`,
`isabelle-performant-ml >=0.3.0,<0.4.0` (0.5.x caps `<0.3.0`, so conda never pairs an old
isabelle-rpc with the moved Theory_Hash). performant-ml: release run 42512348974 of commit 2230786
(dry run 42511638847); isabelle-rpc: release run 42514016045 of commit 832f0f7 (dry run
42513702197, whose verify installed performant-ml 0.3.0 from the channel). Publish green and smoke
green on ubuntu and windows for both; `download-counter.py check` printed nothing for either.
Dependents on the channel: auto-sledgehammer 0.3.0 requires `isabelle-performant-ml
>=0.2.0,<0.3.0`, so it keeps 0.2.1 and cannot be installed together with isabelle-rpc 0.6.0 --
no published Isabelle2026 package needs both yet; isabelle-minilang for Isabelle2026 will, so
auto-sledgehammer's cap must move first. isabelle-rpc 0.5.2 and 0.5.3 keep performant-ml 0.2.1.

Before that, 2026-11-06 — `isabelle-bicompose-rename-fix` 2026.0.2 (build `Isabelle2026_0`,
release tag `Isabelle2026/bicompose_rename_fix/2`) and `isabelle-patch-control` 1.0.1 (build
`pyh4616a5c_0`), released together by the patch tool's `release-features.yml`. 2026.0.2 has the
same patch as 2026.0.1, now with license metadata (`BSD-3-Clause`, from the feature's
`tools/license.txt`; its `LICENSE` in `info/licenses/`), homepage, a README whose install line
names the package itself, and `tools/release_build.sh`, so CI builds its test session. Release run
42185376976 of commit a5e36b1 (dry run 42172977165, green on every job): publish green, smoke green
on ubuntu and windows (it installs 2026.0.2 by the README's line). `download-counter.py check` printed
two lines, release-features.yml:70 `PUBLIC` and smoke.yml:23's input default: both the users'
address that smoke replaces by https://conda-ci.qiyuan.me before installing, not downloads. No
package on the channel depends on either package.

Before that, 2026-11-03 — isabelle-rpc 0.5.3 (build 0): `Context_Callbacks.entry_of_name`
returns the raw `Position.T` and `pack_pos` flattens it, totally (wire unchanged), for
Semantic_Embedding's Isabelle2026 port. Same requirements as 0.5.2 (`isabelle >=2026,<2026.1`,
`isabelle-performant-ml >=0.2.0,<0.3.0`). Release run 41663973356 of commit 84d278e (dry run
41663357367): publish green, smoke green on ubuntu and windows; `download-counter.py check`
printed nothing. Its dependents on the channel, isabelle-minilang and
isabelle-semantic-embedding, require `isabelle >=2025.2,<2025.3` in every published build, so no
solve pairs them with it.

Before that, 2026-11-03 — the first feature packages: `isabelle-patch-control` 1.0.0 (build
`pyh4616a5c_0`, the patch tool, MIT) and `isabelle-bicompose-rename-fix` 2026.0.1 (build
`Isabelle2026_0`), released together by the patch tool's batch workflow `release-features.yml`
(not by this repository; the SKILL isabelle-patch-feature, 3.4 step 8). The feature package pins
`isabelle ==2026 0` and `isabelle-patch-control >=1.0,<2`; it carries no license metadata, since
the patch tool's recipe renderer writes none (reported to the patch tool). Release run
41625412582 of commit 05bcee2 (dry run 41613013357 of f882659, which differs only in downloading
from https://conda-ci.qiyuan.me): attempt 1 lost its osx-64 runner in the `sessions` leg;
attempt 2, a re-run of the failed jobs, published. Smoke failed on ubuntu and windows: it runs
the common README's example `conda create … isabelle isabelle-light-locale`, and
`isabelle-light-locale` is not on the channel (the patch tool's, reported). A solve of `isabelle
isabelle-bicompose-rename-fix` from the channel gives isabelle 2026-0 with both packages. No
package on the channel depends on either.

Before that, 2026-11-02 — isabelle-rpc 0.5.2 (build 0), the port to Isabelle2026: it requires
`isabelle >=2026,<2026.1` and `isabelle-performant-ml >=0.2.0,<0.3.0` (so 0.2.1), and 0.5.1
stays the last release for Isabelle2025-2. Release run 41438626031 of commit 25822f9 (dry run
41438174689): publish green, smoke green on ubuntu and windows. Its dependents on the channel,
isabelle-minilang 0.6.0 (`>=0.4.0`) and 0.7.0 (`>=0.5.1`), require `isabelle >=2025.2,<2025.3`,
so no solve pairs them with it.

Before that, 2026-11-02 — auto-sledgehammer 0.3.0 (build 0), the port to Isabelle2026: it
requires `isabelle >=2026,<2026.1` and `isabelle-performant-ml >=0.2.0,<0.3.0` (so 0.2.1), and
0.2.0 stays the last release for Isabelle2025-2. Release run 41437168147 of commit a99d3dc (dry
run 41436712514): publish green, smoke green on ubuntu and windows. Its one dependent on the
channel, isabelle-minilang (0.6.0 caps it `<0.2.0`, 0.7.0 `<0.3.0`), admits no 0.3.0: minilang's
Isabelle2026 release has to move that cap.

Before that, 2026-11-02 — isabelle-performant-ml 0.2.1 (build 0), the port to Isabelle2026:
it requires `isabelle >=2026,<2026.1`, and 0.2.0 stays the last release for Isabelle2025-2.
Release run 41434756680 of commit 8c6dce3 (dry run 41433548286): publish green, smoke green
on ubuntu and windows. Its dependents on the channel that admit 0.2.1 by their cap
(`<0.3.0`: auto-sledgehammer 0.2.0, isabelle-rpc 0.5.0 and 0.5.1, isabelle-semantic-embedding
0.5.0) all require `isabelle >=2025.2,<2025.3`, so no solve pairs them with it.

Before that, 2026-11-02 — isabelle-mcp 0.7.1 (build 0), the port to Isabelle2026: it
requires `isabelle >=2026,<2026.1`, and 0.7.0 stays the last release for Isabelle2025-2
(tag `last-isabelle2025-2-support` in Isabelle-MCP). Release run 41425365177 of commit
5b6decb (dry run 41424987235): publish green, smoke green on ubuntu and windows. The first
package that accepts isabelle 2026. Then, by the owner's approval, PyPI got 0.7.1 (ci.yml run
41425364665) and the long-gated 0.7.0 (run 40616658139), so the pin the docs give for
Isabelle2025-2, `isabelle-mcp==0.7.0`, resolves on PyPI as well.

Before that, 2026-11-01 — isabelle 2026 (build 0), the official Isabelle2026 with its
official heaps and no patches (`PACKAGING_DESIGN.md` §11). Release run 41282713954 of
commit 4077e12: `audited 6 subdir(s)`, the smoke test green on all five platforms.

Before that, 2026-10-28 — isabelle-mcp 0.7.0 (build 1), the `claude mcp add`
argument-order fix for `isabelle-mcp install --isabelle-bin`, and isabelle-ai 0.3.0
(build 2) with the mcp floor raised to it; `publish-conda.yml`'s banner step repaired on
the way (the 2026-10-28 note below).

Before that, 2026-10-09 — the fourth release wave (2026-10-03..09): performant-ml 0.2.0,
auto-sledgehammer 0.2.0, rpc 0.5.0 and 0.5.1, semantic-embedding 0.5.0, minilang 0.7.0,
isabelle-ai 0.3.0 (build 1), semantic-data 2026.10.09.0024; see "Notes from the fourth wave". Between the second wave and this one
the table below had gone stale: rpc 0.4.1 (2026-08-08), semantic-embedding 0.3.0 and
minilang 0.6.0 (2026-07-26, the layered semantic DB), isabelle-ai 0.2.0, mcp 0.4.0 and
0.6.0, and the first `isabelle-semantic-data` were published without moving their rows.
conda is ahead of PyPI for every package with a PyPI presence (rpc publishes to conda
only since 0.4.1; the embedding package and minilang stayed at 0.2.0 and 0.5.0 on PyPI,
by the owner's decision of 2026-10-03).

---

## Published on https://conda.qiyuan.me

| Package | Version | Shape |
|---|---|---|
| `isabelle` | 2026 (build 1); 2025.2 | per-platform, 5 subdirs. 2026 is the official release unchanged; its build 1 requires `python >=3.12` (build 0, with a bare `python`, was deleted 2026-12-24); 2025.2 predates this rollout. `isabelle-mcp` 0.7.1, 0.7.2 and 0.7.3, `isabelle-performant-ml` 0.2.1, 0.3.0 and 0.3.1, `auto-sledgehammer` 0.3.0, 0.3.1, 0.3.2 and 0.3.3, `isabelle-rpc` 0.5.2, 0.5.3, 0.6.0 and 0.7.0, `isabelle-semantic-embedding` 0.6.0, 0.7.0 and 0.8.0, `isabelle-minilang` 0.7.1 and `isabelle-afp` 2026.10.26 accept 2026 (`isabelle >=2026,<2026.1`), and every feature package below (`isabelle-bicompose-rename-fix`, `isabelle-dynamic-dispatcher`, `isabelle-fast-abbrev-printing`, `isabelle-try0-interrupt-fix`, `isabelle-sledgehammer-fact-trigger`, `isabelle-default-fact-qualifiers`, `isabelle-global-form`, `isabelle-bash-process-kill-on-close`) pins the build `isabelle ==2026 1`; every other package below accepts only 2025.2 (`isabelle >=2025.2,<2025.3`) |
| `isabelle-patch-control` | 1.1.2 | noarch python, the patch tool that applies and reverses feature packages; released by the patch tool's `release-features.yml`, together with feature packages |
| `isabelle-bicompose-rename-fix` | 2026.0.2 (build `Isabelle2026_1`) | noarch generic, **feature package**: patches `src/Pure/thm.ML` of the environment's Isabelle at install; Isabelle2026 only; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-dynamic-dispatcher` | 2026.0.2 (build `Isabelle2026_0`) | noarch generic, **feature package**: patches two files of Pure (`ROOT.ML` and the new `ML/dynamic_dispatcher.ML`) of the environment's Isabelle at install; Isabelle2026 only; built on `isabelle-bicompose-rename-fix` 2026.0.2; no license field; released by the patch tool's `release-features.yml` |
| `isabelle-fast-abbrev-printing` | 2026.0.3 (build `Isabelle2026_0`); 2026.0.2 (build `Isabelle2026_1`) | noarch generic, **feature package**: patches five files of Pure (`item_net.ML`, `consts.ML`, `Isar/proof_context.ML`, `ROOT.ML`, and the new `improved_net.ML`) of the environment's Isabelle at install; Isabelle2026 only; 2026.0.3 is built on `isabelle-dynamic-dispatcher` 2026.0.2, 2026.0.2 on `isabelle-bicompose-rename-fix` 2026.0.2; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-try0-interrupt-fix` | 2026.0.1 (build `Isabelle2026_0`) | noarch generic, **feature package**: patches `src/HOL/Tools/try0_util.ML` of the environment's Isabelle at install; Isabelle2026 only; built on the pristine release; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-bash-process-kill-on-close` | 2026.0.2 (build `Isabelle2026_0`) | noarch generic, **feature package**: patches `src/Pure/System/bash.scala` of the environment's Isabelle at install, so the next Isabelle/Scala command recompiles `lib/classes/isabelle.jar`; Isabelle2026 only; built on the pristine release; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-sledgehammer-fact-trigger` | 2026.0.6 and 2026.0.5 (build `Isabelle2026_0`); 2026.0.3 (build `Isabelle2026_1`) | noarch generic, **feature package**: patches HOL files of the environment's Isabelle at install: 2026.0.6 and 2026.0.5 nine (`Tools/Sledgehammer/sledgehammer_{fact,instantiations,mash,mepo,prover_tactic,util}.ML`, `Tools/Metis/metis_{instantiations,tactic}.ML` and `Tools/try0_util.ML`), 2026.0.3 seven; requires `isabelle-patch-control >=1.1`; Isabelle2026 only; 2026.0.6 and 2026.0.5 are built on `isabelle-fast-abbrev-printing` 2026.0.3 and `isabelle-try0-interrupt-fix` 2026.0.1, 2026.0.3 on `isabelle-fast-abbrev-printing` 2026.0.2; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-default-fact-qualifiers` | 2026.0.4 and 2026.0.3 (build `Isabelle2026_0`) | noarch generic, **feature package**: patches five files of Pure (`Isar/{attrib,bundle,method,proof_context,token}.ML`) of the environment's Isabelle at install; Isabelle2026 only; 2026.0.4 is built on `isabelle-sledgehammer-fact-trigger` 2026.0.6, 2026.0.3 on 2026.0.5; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-global-form` | 2026.0.5 and 2026.0.4 (build `Isabelle2026_0`) | noarch generic, **feature package**: patches nine files (`Pure/{assumption,Isar/local_defs,Isar/local_theory,Isar/specification}.ML`, `HOL/Tools/BNF/bnf_{gfp,lfp,lfp_compat,lfp_rec_sugar,lift}.ML`) of the environment's Isabelle at install; Isabelle2026 only; 2026.0.5 is built on `isabelle-default-fact-qualifiers` 2026.0.4, 2026.0.4 on 2026.0.3; license BSD-3-Clause; released by the patch tool's `release-features.yml` |
| `isabelle-performant-ml` | 0.3.1 | noarch generic, two sessions (`Performant_Isabelle_ML`, `Performant_Isabelle_HOL`) + the prebuilt native library for 5 platforms (thread CPU clocks, the xxh128 theory hash); Isabelle2026 only (0.2.0 is the last for 2025.2) |
| `auto-sledgehammer` | 0.3.3 | noarch generic, session; Isabelle2026 only (0.2.0 is the last for 2025.2); needs performant-ml 0.3.x since 0.3.1, and >=0.3.1 since 0.3.3 |
| `isabelle-rpc` | 0.7.0 | noarch python, session + Python host; Isabelle2026 only (0.5.1 is the last for 2025.2); needs performant-ml 0.3.x since 0.6.0; conda only since 0.4.1 (PyPI stays at 0.4.0) |
| `isabelle-mcp` | 0.7.3 | noarch python, no session, no hooks; Isabelle2026 only (0.7.0 build 1 is the last for 2025.2); PyPI 0.7.3 (0.7.0 to 0.7.2 are on PyPI too) |
| `isabelle-minilang` | 0.7.1 | noarch python, session + AoA; Isabelle2026 only (0.7.0 is the last for 2025.2); PyPI `IsaMini` 0.5.0 (not updated) |
| `rocksdict` | 0.3.29 | third-party repackage, 5 subdirs x CPython 3.11-3.14 |
| `json-spec` | 0.12.0 | third-party repackage, noarch — conda-forge has NO usable version |
| `isabelle-afp` | 2026.10.26 | third-party, noarch generic, component, sources only (no heaps): afp-2026-10-26 plus the local patch (112 `.thy` files), the AFP the semantic data was built from; 1,074 sessions; Isabelle2026 only |
| `isabelle-semantic-embedding` | 0.8.0 | **per-platform, 5 subdirs**, abi3 (3.12-3.14); Isabelle2026 only (0.5.0 is the last for 2025.2); PyPI 0.2.0 (not updated) |
| `isabelle-semantic-data` | 2026.12.15.1741 | noarch generic, **data**: the read-only system layer of the semantic DB, Isabelle2026's generation only; version = export timestamp; 1.31 GiB (all 1.54M records, and the vectors of Isabelle's own libraries; the AFP's are computed on demand); built off-runner; one post-link hook (the vector purge); needs `isabelle-semantic-embedding >=0.8.0` and `isabelle-afp ==2026.10.26` |
| `isabelle-semantic-data-vec-afp` | 2026.12.15.1741 | noarch generic, **data**: the AFP's 1.37M embedding vectors, installed into the data package's `vec-afp/`; 8.37 GiB; needs `isabelle-semantic-data ==` its version; released only together with it, by its workflow |
| `isabelle-ai` | 0.3.1 | noarch generic, **metapackage** — minilang + mcp + semantic-data, no files of its own; its floors are the channel's newest at every release (`minilang >=0.7.1`, `mcp >=0.7.1`, `semantic-data >=2026.12.15.1741`, so Isabelle2026 only; 0.3.0 build 2 is the last for 2025.2) |
| `isabelle-nunchaku` | 0.5.2 | component, **linux-64 only**; **no longer released** (owner, 2026-10-31): its workflow and recipe are removed, the published 0.5.2 stays |

**The rollout is complete.** Every package in the original plan is published, and every one
of them has been installed from the live channel on Linux and on Windows.

`isabelle-rpc` 0.3.4 is the first release that works on Windows at all: `fork_and_launch__`
called `os.fork()`, which does not exist there, so every Windows launch died with
`AttributeError`. It shipped that way through 0.3.3 because the one CI step that would have
executed it was skipped on Windows. Enabling that step is what surfaced it — along with a
CRLF `etc/settings` defect and two ML path defects, in sequence, each hidden behind the
previous one.

(Historical note: 0.1.1 of `isabelle-semantic-embedding` outlived its win-64 defect
deletion on the four non-Windows subdirs until the 2026-07-22 sweep removed it. The bar
that permitted the defect deletion: `CHANNEL_OPERATIONS.md`, "Defect deletions".)

## In flight

- Releases that accept isabelle 2026: isabelle-mcp 0.7.1, isabelle-performant-ml 0.2.1 and
  0.3.0, auto-sledgehammer 0.3.0, 0.3.1 and 0.3.2 and isabelle-rpc 0.5.2, 0.5.3 and 0.6.0
  (2026-11-02..12-13); auto-sledgehammer 0.3.1 moved its cap on performant-ml to 0.3.x, as
  isabelle-minilang for Isabelle2026 needs (it needs auto-sledgehammer and isabelle-rpc 0.6.0
  together); isabelle-minilang 0.7.1 (2026-12-16); every other
  package that depends on `isabelle` still needs one: the SKILL conda-release, "11. A new
  Isabelle release";
  `isabelle-ai` goes last (`RELEASE_ISABELLE.md`, "`isabelle-ai`"): 0.3.1 (2026-12-16).
- (Closed 2026-11-02.) isabelle-mcp's PyPI publishes: the owner approved the `pypi` gate of
  the v0.7.1 ci.yml run 41425364665 (after 0.7.1 was on the conda channel) and then of the
  v0.7.0 run 40616658139 (so that the docs' pin for Isabelle2025-2 resolves); both published.
- (Closed 2026-10-09.) The new `isabelle-semantic-data` 2026.10.09.0024 is published
  (run 37869695496: `audited 6 subdir(s)`, smoke green). It was built on cslh19 and
  handed to CI through the `prebuilt` input — see the fourth-wave notes for why.
- (Closed 2026-10-05.) Semantic_Embedding's PyPI gate for 0.5.0 (wheels run 37188265593)
  was **rejected** by the owner's decision; that run therefore ends as `failure` with
  `verify-published` skipped, and PyPI stays at 0.2.0 — see the fourth-wave notes.

2026-07-22, after the second wave: the channel was swept — 16 stale files deleted across
all six subdirs (rpc 0.3.1–0.3.4, mcp 0.3.0, minilang 0.4.0, auto-sledgehammer 0.1.0,
semantic-embedding 0.1.1/0.1.2), under what was then framed as a latest-version-only
retention policy. Per-file log: "Deletion log" below.

2026-07-28: superseded-version deletion **reworded from that automatic-retention framing
to owner-selected sweeps** — no automatic policy; the owner picks from computed candidates
(files with a strictly newer version in the same subdir). New tool:
`scripts/sweep-old-versions.py` edits the per-subdir metadata surgically — no package
downloads, machine-gated against concurrent publish runs, verification anchored on the
owner's plan file. Design + three-reviewer adversarial-debate record:
`CONDA_CHANNEL_SWEEP_PLAN.md` in the owner's working tree; user manual:
`CHANNEL_OPERATIONS.md`, "Sweeping superseded versions". First run deleted 7 files
(isabelle-ai 0.1.0, isabelle-minilang 0.5.0, isabelle-semantic-embedding 0.2.0 × 5
platform subdirs), all externally verified; every package on the channel again has
exactly one version.

2026-10-09: `isabelle-ai-0.3.0-h4616a5c_0.conda` (build 0, the stale floors) deleted
with the same tool, whose candidate rule now also covers a lower build number of the
same version. The 15 other candidates it listed that day (every pre-wave version, see
the fourth-wave notes) were left in place — the owner's choice, one file only.

2026-10-28: isabelle-mcp 0.7.0 has **two builds** on the channel, both from commit
7675c88. The tag run (Isabelle-MCP run 40616658488) uploaded build 0 and then failed at
`publish-conda.yml`'s banner step, which 85dc11b had added and which had never run in CI,
so the index was not pushed. Two causes: the publish job checked out nothing, so the
banner files existed for no caller; and its assertion grepped for `conda install -c`,
which the banner never says. Fixed in 01ad592: the job now first checks out its own repo
at `job.workflow_repository` / `job.workflow_sha` and dry-runs the banner on a stub page
before the upload. "Re-run failed jobs" could not pick up that fix (it pins the reusable
workflow to the first attempt's commit), so build 1 was dispatched from the v0.7.0 tag
(run 40621147956); the pull step indexed the stranded build 0 along with it. Build 0 is
a sweep candidate (superseded by build 1). The first in-repo caller after the fix,
isabelle-ai 0.3.0 build 2 (run 40622793605), also passed; its build 1 is likewise a sweep
candidate now.

## Notes from the fourth wave (2026-10-03/04)

The content released is each repository's state at the moment the owner said "release"
(2026-10-03), plus the edits approved for the release itself. Dependencies first; every
package went dry run → annotated tag → tag run, and every
publish job's audit read `audited 6 subdir(s)`.

- **The isabelle-performant-ml series moved to 0.2.x**, and the three recipes that capped
  it at `<0.2.0` (auto-sledgehammer, isabelle-rpc, isabelle-semantic-embedding) moved to
  `>=0.2.0,<0.3.0` in the same wave. Load-bearing for auto-sledgehammer (its session is a
  child of `Performant_Isabelle_HOL`, new in 0.2.0); for the other two the cap had to move
  or isabelle-minilang would have been unsolvable.
- **isabelle-rpc 0.5.1 exists because of a concurrent development commit.** While the
  wave was running, another session moved `IsaTerm` into `Isabelle_RPC_Host` (rpc
  `f9896eb`) and made Isa-Mini import it from there (`c402ea8`). Isa-Mini's `main` then
  needed an rpc newer than the 0.5.0 just published; the owner chose to publish the class
  as 0.5.1 and release minilang 0.7.0 from `main` with the floor `isabelle-rpc >=0.5.1`,
  rather than release minilang from a commit off `main`.
- **minilang's first dry run failed in `verify`**: `Minilang_AoA.thy` had gained
  `ML_file "proof_store_AoA.ML"` on 2026-08-09 and the recipe's hand-enumerated `Agent/`
  whitelist had not followed. The verify step ("every shipped session BUILDS from the
  installed package") is what caught it; nothing broken was published. The enumeration
  stays (it exists to keep `secret.sh` and dev code out of a public channel), so this is
  a list to update whenever that theory's `ML_file` lines change.
- **semantic-embedding's first dry run failed on a timing test**:
  `test_vecarith.py::test_the_kernel_releases_the_gil` on the macOS universal2 leg
  (stall 2.65 ms against a 3.50 ms call, threshold 0.5), green on the three other legs
  and green on a fresh dispatch the next day. A scheduler-jitter flake of a test that
  already takes the best of three rounds; not changed in this wave.
- **A `pipefail` SIGPIPE race in `publish-conda.yml`** failed the isabelle-rpc 0.5.1
  publish once: `rclone version | head -1` exits `head` after one line and rclone dies
  with 141 if it is still writing. Fixed (`sed -n 1p`, also the four `--version | head -1`
  lines in `build.yml`); the publish was re-run and succeeded. Nothing had been uploaded.
- **isabelle-ai 0.3.0 was published twice, and the first one is gone.** Build 0
  (2026-10-05) kept the 0.2.0 floors (`minilang >=0.6.0`, `mcp >=0.3.0`,
  `semantic-data >=2026.07.26`) under the recipe's old doctrine of raising a floor only
  when the pair stops working below it. The owner overruled that on 2026-10-09: a
  metapackage whose floors lag is one `conda update isabelle-ai` does nothing with, so
  every isabelle-ai release carries the channel's newest versions. Build 1 (same version, `build_number=1`, the input the
  workflow had for this; dry run 37886355252, publish 37886735015, smoke green)
  floors `minilang >=0.7.0`, `mcp >=0.6.0`, `semantic-data >=2026.10.09`; build 0 was
  deleted the same day with the sweep tool (below). The smoke now also asserts
  `isabelle-semantics status` prints `system : conda …` — the installed library really
  reads the installed data payload — because `status` exits 0 either way.
- **PyPI was deliberately not updated.** `Isabelle_Semantic_Embedding` 0.5.0 requires
  `isabelle-rpc>=0.5.0`, which PyPI does not have (rpc is conda-only since 0.4.1), so the
  post-publish `dependencies resolve` check would fail forever and `pip install ==0.5.0`
  could never succeed; `IsaMini` 0.7.0 would need that embedding release. conda is ahead,
  which the rule permits.
- **The data package is built off-runner now.** Its payload grew twelvefold since July
  (1.44M records, a 17 GB vector store; the `.conda` is 8.99 GiB). rattler-build 0.69.1
  packages it fine, then re-indexes the output channel, and rattler_index reads the
  whole archive into memory (`reader.bytes().collect::<Vec<u8>>()`, then in-memory
  sha256/md5; the same code in rattler_index 0.33.2) — measured at a 17.2 GiB peak,
  which reclaimed 15 GiB hosted runners three times (37565271795, 37570530666,
  37573774046; the VM dies 3–8 min after "Checking for symlinks", with the archive
  already written). The workflow therefore takes a `prebuilt` dispatch input: the
  `.conda`, built elsewhere by the same recipe and the channel's own library, is
  fetched from the ANTPG/MLML-data dataset and goes through the unchanged sanity
  check, artifact handoff, publish guard and smoke. The 2026.10.09.0024 package was
  built on cslh19 (export 1 min, rattler-build 8 min, upload ~30 min). Along the way:
  the recipe moves the payload into the prefix instead of letting rattler-build copy
  it (a `source: path:` meant a second 19 GB on disk), the workflow deletes the
  tarball and the extracted database as soon as each is done with and prints `df`
  at every step, and the sanity check streams the archive instead of buffering
  17 GiB through `io.BytesIO` (which cost one more runner, 37868416138). Installing
  the package needs no such memory: measured with micromamba, 614 MiB peak RSS for
  the whole stack, 56 s from a local channel, 18 GB on disk plus the cached archive.
- `main` of Performant_Isabelle_ML carries one commit past the released `ea3fef5`
  (`67a504b`, Event_Log.never_raising, another session's), unpushed at the time of
  writing; the superproject's submodule pointer for it was therefore not moved.

## Notes from the second wave (2026-07-22)

- **The PyPI floors were load-bearing, not cosmetic**: minilang 0.5.0 calls
  `Connection.set_current`, which exists only from isabelle-rpc 0.4.0, so BOTH its
  pyproject and recipe floors moved to `>=0.4.0`. semantic-embedding 0.2.0 raised the same
  floor for coherence (it is the rpc-0.4.0 companion) though it calls no 0.4.0-only API.
- **Tag-triggered PyPI publishes stop at the `pypi` environment gate** (Isabelle-MCP
  ci.yml, Semantic_Embedding wheels.yml). Approve with
  `gh api -X POST repos/OWNER/REPO/actions/runs/RUN/pending_deployments ...` — the token
  can, and a watcher that polls `pending_deployments` catches the stall instead of waiting
  on a run that will never finish by itself.
- **`IsaMini` on PyPI resumed at 0.5.0** after stalling at 0.3.5 (2025-05). Isa-Mini has
  no PyPI workflow; the upload was `twine` by hand with `TWINE_PASSWORD` from
  `~/secret.sh`, conda published first per the never-behind-PyPI rule.
- isabelle-performant-ml was deliberately NOT released: its two commits since v0.1.0
  changed only CI and a SKILL file, not package content. isabelle-ai's floors
  (`minilang >=0.4.0`, `mcp >=0.3.0`) still hold; no republish.

## Notes on the two packages that landed last

**`isabelle-ai`** lives HERE, in `conda/metapackage/isabelle-ai/`, not in a component repo:
the "recipe beside its source" rule presupposes a source, and this has none. Its own
directory rather than `conda/third-party/`, whose name carries "upstream's artifact, pinned
by sha256" — none of which applies. Floors, not exact pins: a metapackage that pins `==`
must be republished for every release of either half. (Since 2026-10-09 it is
republished at every wave regardless, with its floors raised to the channel's newest;
floors rather than `==` still let the solver move up
between waves.) Empty by construction, and the
workflow asserted exactly that — no file outside `info/`, `depends` equal to those two and
nothing more, `subdir: noarch`. Dry-run green on the first attempt.

**`isabelle-minilang`'s Windows registration was never minilang's bug.** Its Windows smoke
failed with "the component is not registered" while `etc/components` listed its four
dependencies, which read as a defect in its own post-link hook. It was not: the probe
(`minilang-win-hook-probe.yml`, which strips the `>nul 2>&1` the real hook needs) showed
`isabelle components -u` exiting 2 on `*** Illegal char <\n>` in a path belonging to
`isabelle-semantic-embedding`'s jar. That is the SAME CRLF defect that got 0.1.1's win-64
build deleted — `components -u` validates the whole component set, so one dependency's
carriage return takes the caller down with it. Publishing 0.1.2 and deleting the bad build
fixed minilang's registration with no change to minilang. Re-running the failed smoke was
the whole fix.

The general shape, since it cost three separate investigations: **a failure in package A's
hook may belong to package B**, because `isabelle components` is a whole-set operation.
Suspect the dependencies before the hook.

---

## Decisions already made — do not reopen

- **A component's Python and Isabelle halves are one conda package.** They are one project
  and ship together. (A repository may release more than one package.)
- **Each component owns its own CI** (`release-conda.yml` in its own repo). Only the R2
  publish step is shared, via `publish-conda.yml` here. Copies of the release workflow are
  allowed to drift; the drift that is a *defect* is "same operation spelled two ways".
- **Recipes live in each component repo**, not centrally. A central `components.toml` was
  written and deleted — it only existed to feed a centralised pipeline we rejected.
- **`isabelle-repl` is NOT published** — it needs a patch we deliberately do not carry in
  the `isabelle` package. Isa-Mini's ROOT was split so its shipped session does not need it.
- **`isabelle-minilang` must contain AoA.** AoA is Isa-Mini's main product; a minilang
  package without it would be misnamed. That is why it is last in the order.
- **`isabelle-ai`, not `isabelle-aoa`**, for the metapackage: `isabelle-mcp` has no
  dependency edge to minilang, so only a metapackage can bind them.
- **Versions** track each project's existing line: `isabelle-rpc` 0.3.1 (PyPI 0.3.0),
  `isabelle-minilang` 0.4.0, `isabelle-mcp` 0.3.0. Only `auto-sledgehammer` starts at 0.1.0.
  conda must never fall **behind** PyPI.
- **Publishing is `copy`, never `sync`.** Many publishers share one channel and `sync`
  deletes what it does not see locally.
- **Third-party repackaging is acceptable** when conda-forge lacks a platform — the wheel is
  upstream's own artifact, pinned by sha256. Maintenance is a checklist item, not a build.
- **Precompiled natives are acceptable for `semantic-embedding`, but OUR pipeline must build
  them** — no downloading someone else's binary, no shelling a PyPI wheel. `wheels.yml`
  already builds them on native runners; the conda job consumes that, called via
  `workflow_call` rather than copied.
- **A component registers in the installing user's directory**: its post-link writes
  `$ISABELLE_HOME_USER/etc/components`, Isabelle's supported path, which keeps the base
  package unaware of components. A `components.d` drop-in in the base `etc/settings` was
  rejected. Accepted limitation: on a shared or read-only environment other users do not
  see the registration.
- Existing published packages are **never** retracted or rebuilt. Improvements apply from
  each package's next release. Deletion has exactly two grounds, both procedural in
  `CHANNEL_OPERATIONS.md`, "Deleting from the channel": the defect bar (an
  artifact that renders the tool unusable AND misattributes the cause; used once, for
  `isabelle-semantic-embedding` 0.1.1 win-64 only: "Deletion log" below) and
  owner-selected sweeps of superseded versions (since 2026-07-28).
- **PyPI is given up for `isabelle-semantic-embedding`** (owner, 2026-12-16: "PyPI 也明确放弃了"). It
  stays at 0.2.0 there. The `pypi` gates of its wheels runs stay unapproved (0.7.0's, run 49468450702, waits
  there), and a wheels run that fails only for PyPI's sake (0.8.0's, run 49572067938, failed for the macOS runner
  shortage) or a red PyPI check is not followed up.

---

## Resuming

Nothing of the fourth wave is left.

**Expect dry runs to fail, and let them.** semantic-embedding's first release took about
eight; this wave took one or two per package, each failure on something real (a stale
whitelist, a concurrent commit) or on CI noise (a timing test, a SIGPIPE race). The failure
point moved forward each time rather than any single run being wasted. Budget for that
rather than treating a red dry run as a setback.

`Semantic_Embedding` was **renamed on GitHub** to `Isabelle_Semantic_Embedding`.

## Deletion log

| Package | Version | Subdir | Why | When |
|---|---|---|---|---|
| `channel-smoke-test` | 0.1.x | unknown | a test package; its deletion was not logged | unknown |
| `isabelle-semantic-embedding` | 0.1.1 | win-64 | CRLF `etc/settings` → CR in the classpath → `isabelle build` could build no session at all, not even HOL, and the error named a jar path | 2026-07-19, after 0.1.2 shipped |
| `isabelle-rpc` | 0.3.1–0.3.4 | noarch | policy sweep (0.4.0 is latest) | 2026-07-22 |
| `isabelle-mcp` | 0.3.0 | noarch | policy sweep (0.3.1) | 2026-07-22 |
| `isabelle-minilang` | 0.4.0 | noarch | policy sweep (0.5.0) | 2026-07-22 |
| `auto-sledgehammer` | 0.1.0 | noarch | policy sweep (0.1.1) | 2026-07-22 |
| `isabelle-semantic-embedding` | 0.1.1, 0.1.2 | all four unix subdirs; win-64 had only 0.1.2 left | policy sweep (0.2.0) | 2026-07-22 |
| `isabelle-ai` | 0.1.0 | noarch | owner-selected sweep; superseded by 0.2.0 | 2026-07-28 |
| `isabelle-minilang` | 0.5.0 | noarch | owner-selected sweep; superseded by 0.6.0 | 2026-07-28 |
| `isabelle-semantic-embedding` | 0.2.0 | all five platform subdirs | owner-selected sweep; superseded by 0.3.0 | 2026-07-28 |
| `isabelle-ai` | 0.3.0 (build 0) | noarch | owner-selected sweep; superseded by 0.3.0 build 1, the republish with the raised floors | 2026-10-09 |
| `isabelle` | 2026 (build 0) | linux-64 | defect: its bare `python` let conda's default solver (26.10+) replace python with 1.6 on a removal, after which installs failed with `python 1.6.*`; superseded by 2026 build 1 | 2026-12-24 |
| `isabelle` | 2026 (build 0) | osx-64 | defect: as linux-64 | 2026-12-24 |
| `isabelle` | 2026 (build 0) | win-64 | defect: as linux-64, with python 3.7.1 | 2026-12-24 |
| `isabelle` | 2026 (build 0) | linux-aarch64 | owner-selected sweep; superseded by 2026 build 1 | 2026-12-24 |
| `isabelle` | 2026 (build 0) | osx-arm64 | owner-selected sweep; superseded by 2026 build 1 | 2026-12-24 |
| `isabelle-bicompose-rename-fix` | 2026.0.1 | noarch | owner-selected sweep; superseded by 2026.0.2 | 2026-12-24 |
| `isabelle-bicompose-rename-fix` | 2026.0.2 (build `Isabelle2026_0`) | noarch | owner-selected sweep; superseded by 2026.0.2 build 1 | 2026-12-24 |
| `isabelle-fast-abbrev-printing` | 2026.0.2 (build `Isabelle2026_0`) | noarch | owner-selected sweep; superseded by 2026.0.2 build 1 | 2026-12-24 |
| `isabelle-sledgehammer-fact-trigger` | 2026.0.1, 2026.0.2 | noarch | owner-selected sweep; superseded by 2026.0.3 | 2026-12-24 |
| `isabelle-sledgehammer-fact-trigger` | 2026.0.3 (build `Isabelle2026_0`) | noarch | owner-selected sweep; superseded by 2026.0.3 build 1 | 2026-12-24 |

Rows dated 2026-07-22 say "policy sweep": the automatic-retention framing of the time,
since replaced by owner-selected sweeps.
