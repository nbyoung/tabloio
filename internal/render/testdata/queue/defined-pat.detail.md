# Contributor work queue

**What do I do next?** Base · ref `main` · person pat@example.org · level detail

Legend: `tabloio gates`.

7 items: 0 reviews owed, 0 authorisations owed, 2 work ready, 2 reaffirmations, 3 work waiting.

| Kind | Task | Gate | Model | Since |
|---|---|---|---|---|
| Work ready | `b2c9` Leaf | 📐 design |  | 2026-09-01 |
| Work ready | `a9b0` Planned leaf | 📝 defined |  | 2026-09-02 |
| Reaffirmation | `f7a8` Reviewed leaf | 📝 defined |  | 2026-09-02, 0 days |
| Reaffirmation | `d5e6` Defined proposal | 📝 defined |  | 2026-09-02, 0 days |
| Work waiting | `f7a8` Reviewed leaf; handed off; waits for the review by olive@example.org | 📐 design |  | 2026-09-02 |
| Work waiting | `c3d4` Proposed leaf; proposed; waits for its authorisation by olive@example.org | 📝 defined |  | 2026-09-02 |
| Work waiting | `d5e6` Defined proposal; proposed; waits for its authorisation by olive@example.org | 📐 design |  | 2026-09-02 |

## 1. Reviews owed: none

## 2. Authorisations owed: none

## 3. Work ready: 2

**`b2c9` Leaf** at 📐 design

- Gate: 📐 design, Design: A model and sufficient tests exist
- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
  2. The design defines the field evaluation criteria that the validation gate applies
  3. The design names its sources: every externally sourced component, identified and referenced
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision
- Contributor: 🧑 **pat@example.org**
- References: [README.md](README.md)
- Status: 📝 defined 🟢 nominal, 2026-09-01, olive@example.org, `8ce7d99`
- Brief: `tabloio queue --person pat@example.org --ref main --brief b2c9 design`

**`a9b0` Planned leaf** at 📝 defined

- Gate: 📝 defined, Defined: Title, description, assignee and references define the outcome
- Risk: Nobody agrees what the task delivers, why, or who answers for it
- Conditions:
  1. The title is a noun phrase that names the main artefact the task delivers or the property it achieves
  2. The title is short enough to recognise at a glance and specific enough to tell the task apart from every other task in the project
  3. The description states the outcome, its purpose and its scope, including what lies outside it, well enough that an informed domain expert can specify the mockup and the functional prototype
  4. The assignee answers for all the task's work, doing it or delegating it through the task's junctions
  5. The references cite every applicable historical precedent, requirement, design pattern and technical constraint
  6. The junctions, the task's own or those it inherits, record each gate that does not apply and each gate the task hands to a subproject
  7. The requirements name every task whose result this task needs
- Guidance:
  - The description states the outcome, not the method; detail that belongs to the design binds the solution too early
  - A change to an authorised task by anyone but one of its authorities returns it to proposed (the Tableaux README.md, Proposed and authorised tasks), so a definition that has to change often was not ready
  - A task with no applicable reference carries none; the condition asks for every reference that applies, not for at least one
- Contributor: 🧑 **pat@example.org**
- References: [README.md](README.md)
- Status: ❔ undefined ⚪ undefined, 2026-09-02, `77cbe1f`
- Brief: `tabloio queue --person pat@example.org --ref main --brief a9b0 defined`

## 4. Reaffirmations: 2

**`f7a8` Reviewed leaf**, 📝 defined, 2026-09-02, 0 days

- Gate: 📝 defined, Defined: Title, description, assignee and references define the outcome
- Contributor: 🧑 **pat@example.org**
- Reviewer: 👀 olive@example.org
- References: [README.md](README.md)
- Status: 📝 defined 🟢 nominal 👓 review, 2026-09-02, **pat@example.org**, `7c583a8`: The design waits on the branch
- To reaffirm: `tabloio reaffirm f7a8`

**`d5e6` Defined proposal**, 📝 defined, 2026-09-02, 0 days

- Gate: 📝 defined, Defined: Title, description, assignee and references define the outcome
- Contributor: 🧑 **pat@example.org**
- References: [README.md](README.md)
- Status: 📝 defined 🟢 nominal, 2026-09-02, **pat@example.org**, `ff6c16b`
- To reaffirm: `tabloio reaffirm d5e6`

## 5. Work waiting: 3

**`f7a8` Reviewed leaf** at 📐 design

- Gate: 📐 design, Design: A model and sufficient tests exist
- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
  2. The design defines the field evaluation criteria that the validation gate applies
  3. The design names its sources: every externally sourced component, identified and referenced
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision
- Contributor: 🧑 **pat@example.org**
- Reviewer: 👀 olive@example.org, from `f7a8`
- References: [README.md](README.md)
- Waits for: handed off; waits for the review by olive@example.org
- Status: 📝 defined 🟢 nominal 👓 review, 2026-09-02, **pat@example.org**, `7c583a8`: The design waits on the branch
- Do not start: the cause stands.

**`c3d4` Proposed leaf** at 📝 defined

- Gate: 📝 defined, Defined: Title, description, assignee and references define the outcome
- Risk: Nobody agrees what the task delivers, why, or who answers for it
- Conditions:
  1. The title is a noun phrase that names the main artefact the task delivers or the property it achieves
  2. The title is short enough to recognise at a glance and specific enough to tell the task apart from every other task in the project
  3. The description states the outcome, its purpose and its scope, including what lies outside it, well enough that an informed domain expert can specify the mockup and the functional prototype
  4. The assignee answers for all the task's work, doing it or delegating it through the task's junctions
  5. The references cite every applicable historical precedent, requirement, design pattern and technical constraint
  6. The junctions, the task's own or those it inherits, record each gate that does not apply and each gate the task hands to a subproject
  7. The requirements name every task whose result this task needs
- Guidance:
  - The description states the outcome, not the method; detail that belongs to the design binds the solution too early
  - A change to an authorised task by anyone but one of its authorities returns it to proposed (the Tableaux README.md, Proposed and authorised tasks), so a definition that has to change often was not ready
  - A task with no applicable reference carries none; the condition asks for every reference that applies, not for at least one
- Contributor: 🧑 **pat@example.org**
- References: [README.md](README.md)
- Waits for: proposed; waits for its authorisation by olive@example.org
- Status: ❔ undefined ⚪ undefined, 2026-09-02, `ff6c16b`
- Do not start: the cause stands.

**`d5e6` Defined proposal** at 📐 design

- Gate: 📐 design, Design: A model and sufficient tests exist
- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
  2. The design defines the field evaluation criteria that the validation gate applies
  3. The design names its sources: every externally sourced component, identified and referenced
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision
- Contributor: 🧑 **pat@example.org**
- References: [README.md](README.md)
- Waits for: proposed; waits for its authorisation by olive@example.org
- Status: 📝 defined 🟢 nominal, 2026-09-02, **pat@example.org**, `ff6c16b`
- Do not start: the cause stands.

Command: `tabloio queue --person pat@example.org --ref main --level detail`
