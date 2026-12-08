# Gate definition

**What do the columns and symbols mean?** Base · ref `before` · level detail

## Gates

| # | Symbol | Gate | Key | Criteria |
|--:|:-:|---|---|---|
| 1 | ❔ | Undefined | `undefined` | No one has started work on the definition |
| 2 | 📝 | Defined | `defined` | Title, description, assignee and references exist |
| 3 | 📐 | Design | `design` | A model and sufficient tests exist |
| 4 | 🚀 | Release | `release` | All variants documented and approved |

## States

| Symbol | State | Severity | Synopsis |
|:-:|---|--:|---|
| ⚪ | `undefined` | 0 | The work has not yet been defined |
| 🟢 | `nominal` | 1 | The work is proceeding as expected |
| 🔴 | `stalled` | 3 | Practically all progress has stalled |
| ✅ | `complete` | 0 | All deliverables satisfy their requirements |

## Reasons

| Symbol | Reason | Synopsis |
|:-:|---|---|
| ⛔ | `blocked` | An external resource is unavailable |

## Junction marks

| Mark | Meaning | Junction |
|:-:|---|---|
| 🧑 | A person contributes | Plain |
| 🤖 | An agent contributes | Plain |
| 👀 | A reviewer accepts | Plain |
| 🪆 | A subproject does the work | Recursive |
| — | The gate does not apply | Not applicable |

Command: `tabloio gates --ref before --level detail`
