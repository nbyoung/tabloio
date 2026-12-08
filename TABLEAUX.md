# Global tableau

**How does the whole project stand?** tabloio · ref `main` · window 1 · level glance

Legend: `tabloio gates`.

| Id | Task | ❔…📐 ×0 | 🧱 | 📏 | 🔗 | 🌍 | 🚀 |
|---|---|:-:|:-:|:-:|:-:|:-:|:-:|
| [`07e0`](.tableaux/tasks/07e0.yaml) | **tabloio** |  | 🟢 | 🤖 | 🤖 | 🤖👀 | 🧑 |
| [`0a2f`](.tableaux/tasks/0a2f.yaml) | &nbsp;&nbsp;Bootstrap |  |  |  |  |  | ✅ |
| [`1093`](.tableaux/tasks/1093.yaml) | &nbsp;&nbsp;**Renderers** (5) |  |  |  |  | 🟢 | 🧑 |
| [`5ca9`](.tableaux/tasks/5ca9.yaml) | &nbsp;&nbsp;Read commands |  |  |  |  | 🟢 | 🧑 |
| [`b618`](.tableaux/tasks/b618.yaml) | &nbsp;&nbsp;Write commands |  |  |  |  | 🟢 | 🧑 |
| [`1422`](.tableaux/tasks/1422.yaml) | &nbsp;&nbsp;Snapshot workflow |  |  |  |  | 🟢 | 🧑 |
| [`e4c7`](.tableaux/tasks/e4c7.yaml) | &nbsp;&nbsp;Agent briefs |  |  |  |  | 🟢 | 🧑 |
| [`5b01`](.tableaux/tasks/5b01.yaml) | &nbsp;&nbsp;Gate conditions in briefs and detail views |  | 🟢 | 🤖 | 🤖 | 🤖👀 | 🧑 |

❔ undefined · 📐 design · 🧱 implementation · 📏 unit · 🔗 integrate · 🌍 validate · 🚀 release · 🟢 nominal · ✅ complete · 🧑 a person contributes · 🤖 an agent contributes · 👀 a reviewer accepts.

## Notes

| Rows | Date | Note | From |
|---|---|---|---|
| `07e0` | 2026-10-23 | The mirror, the gate definition blocks, the queue fields and the brief rows stand with T1 to T12 on tablo 973fb73; the unit gate runs T1 to T12 as design 5b01 maps them; the corpus lock names 92d8eee with tooling 50a373b, the commit the tooling fixtures describe, until a task draws them again at b678789; tableaud 4a42 waits on this implementation | rolled up from `5b01` Gate conditions in briefs and detail views |
| `0a2f` | 2026-11-06 | Released as v0.2.1 on baee4c0 by Release run 41651428332, which publishes six archives for Linux, macOS and Windows on amd64 and arm64 with checksums.txt; go.mod requires tablo v0.2.0 |  |
| `1093` | 2026-10-27 | The owner accepted validate in fb9fd65 on the checks e3ed.1 to e3ed.3 of the validate checklist. TABLEAUX.md on GitHub equals tableau --level glance on a clone at main (EQUAL after the pull to 77e8bdf), it reads well on GitHub, and a task page reads well in the Preview tab of a comment box. The field tests found the two equal at 4069962 and the gate and task views rendering at detail with exit 0. | rolled up from `e3ed` Legend and task renderers |
| `5ca9` | 2026-10-30 | The owner reviews validate in d3e6f76 and the checks of the ten commands on the plan, of the renderings beside the plan and of the cost pass; the ten read commands at three levels in two formats on 15 plans run 900 times and all exit 0, the slowest on the plan of 67 tasks being history at provenance in 1131 ms |  |
| `b618` | 2026-10-28 | The owner accepted validate in 100cf5e on the checks b618.1 to b618.5 of the validate checklist on a real terminal, and on b618.6, tablotui's use, through the checks 518e.1 to 518e.17 of tablotui's checklist, which the owner passed in tablotui's review abbfb12. The repair of the terminal check (merge e8864c5, decision 17) stands, so standard input from /dev/null or a pipe exits 2 with no plan and no commit without --yes. The field tests ran the five write commands in a scratch clone on the repaired binary and found them committing with --yes, and exit 1 with no commit for a hand the method refuses. |  |
| `1422` | 2026-10-23 | The tools follow design 1422 under the owner's review (8ebdc09), on 7 of 7 points of the text, T1 to T14 on tabloio v0.2.0 and tablo v0.2.0 with the hook in a median of 66 ms, and the plan valid with the tablo clone mapped; GitHub shows the trunk-only regenerate skipped on the branch push 28444e5, contents write against the default read, the GITHUB\_TOKEN push f5d2558 starting no run, and the deploy key's push 71f5ab7 onto the ruleset-protected main followed by one run at the fixed point |  |
| `e4c7` | 2026-10-30 | The owner reviews validate in d3e6f76 and the checks of the dispatched brief against the generated one, of the identity and trailers of the agent's commits and of the validator pass; 156 items of work ready on 15 plans each have a brief that holds A1 to A7, its six parts and part 6's reproduction, A1's negative probe holds on every plan, and agents dispatch from generated briefs plus the dispatcher's own lines at waves 3 and 4 |  |
| `5b01` | 2026-12-08 | The mirror, the gate definition blocks, the queue fields and the brief rows stand with T1 to T12 on tablo 973fb73; the unit gate runs T1 to T12 as design 5b01 maps them; the corpus lock names 92d8eee with tooling 50a373b, the commit the tooling fixtures describe, until a task draws them again at b678789; tableaud 4a42 waits on this implementation |  |

Command: `tabloio tableau --ref main --window 1 --level glance`
