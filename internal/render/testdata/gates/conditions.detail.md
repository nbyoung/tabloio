# Gate definition

**What do the columns and symbols mean?** Base · ref `main` · level detail

## Gates

| # | Symbol | Gate | Key | Criteria |
|--:|:-:|---|---|---|
| 1 | ❔ | Undefined | `undefined` | No one has started work on the definition |
| 2 | 📝 | Defined | `defined` | Title, description, assignee and references define the outcome |
| 3 | 📐 | Design | `design` | A model and sufficient tests exist |
| 4 | 🚀 | Release | `release` | All variants documented and approved |

**❔ undefined**, Undefined: No one has started work on the definition

- Risk: None; the gate records a need and retires no risk

**📐 design**, Design: A model and sufficient tests exist

- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
  2. The design defines the field evaluation criteria that the validation gate applies
  3. The design names its sources: every externally sourced component, identified and referenced
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision

**🚀 release**, Release: All variants documented and approved

- Conditions:
  1. The released artefacts are exactly the validated ones, identified by version and digest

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
