# Gate definition

**What do the columns and symbols mean?** Base · ref `main` · level detail

## Gates

| # | Symbol | Gate | Key | Criteria |
|--:|:-:|---|---|---|
| 1 | ❔ | Undefined | `undefined` | No one has started work on the definition |
| 2 | 📝 | Defined | `defined` | Title, description, assignee and references exist |
| 3 | 📐 | Design | `design` | A model and sufficient tests exist |
| 4 | 🚀 | Release | `release` | All variants documented and approved |

**📐 design**, Design: A model and sufficient tests exist

- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision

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

Command: `tabloio gates --ref main --level detail`
