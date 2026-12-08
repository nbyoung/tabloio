# Contributor work queue

**What do I do next?** Base · ref `main` · person olive@example.org · level detail

Legend: `tabloio gates`.

4 items: 1 review owed, 2 authorisations owed, 0 work ready, 1 reaffirmation, 0 work waiting.

| Kind | Task | Gate | Model | Since |
|---|---|---|---|---|
| Review owed | `f7a8` Reviewed leaf | 📐 design |  | 2026-09-02 |
| Authorisation owed | `c3d4` Proposed leaf; proposed; the deciding commit is not by an authority | ❔ undefined |  | 2026-09-02 |
| Authorisation owed | `d5e6` Defined proposal; proposed; the deciding commit is not by an authority | 📝 defined |  | 2026-09-02 |
| Reaffirmation | `b2c9` Leaf | 📝 defined |  | 2026-09-01, 1 day |

## 1. Reviews owed: 1

**`f7a8` Reviewed leaf** at 📐 design

- Gate: 📐 design, Design: A model and sufficient tests exist
- Risk: The solution does not hold across every environment, input and interface, or its parts do not compose
- Conditions:
  1. The design models the composite system's function and performance well enough to implement from
  2. The design defines the field evaluation criteria that the validation gate applies
  3. The design names its sources: every externally sourced component, identified and referenced
- Guidance:
  - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision
- Contributor: 🧑 pat@example.org
- Reviewer: 👀 **olive@example.org**, from `f7a8`
- References: [README.md](README.md)
- Status: 📝 defined 🟢 nominal 👓 review, 2026-09-02, pat@example.org, `7c583a8`: The design waits on the branch
- To accept: `tabloio review f7a8 design`

## 2. Authorisations owed: 2

**`c3d4` Proposed leaf** at ❔ undefined

- Gate: ❔ undefined, Undefined: No one has started work on the definition
- Authorises: 📝 defined, Defined: Title, description, assignee and references define the outcome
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
- Contributor: 🧑 pat@example.org
- References: [README.md](README.md)
- Cause: proposed; the deciding commit is not by an authority
- Status: ❔ undefined ⚪ undefined, 2026-09-02, `ff6c16b`
- To authorise: `tabloio authorise c3d4`

**`d5e6` Defined proposal** at 📝 defined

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
- Contributor: 🧑 pat@example.org
- References: [README.md](README.md)
- Cause: proposed; the deciding commit is not by an authority
- Status: 📝 defined 🟢 nominal, 2026-09-02, pat@example.org, `ff6c16b`
- To authorise: `tabloio authorise d5e6`

## 3. Work ready: none

## 4. Reaffirmations: 1

**`b2c9` Leaf**, 📝 defined, 2026-09-01, 1 day

- Gate: 📝 defined, Defined: Title, description, assignee and references define the outcome
- Contributor: 🧑 pat@example.org
- References: [README.md](README.md)
- Status: 📝 defined 🟢 nominal, 2026-09-01, **olive@example.org**, `8ce7d99`
- To reaffirm: `tabloio reaffirm b2c9`

## 5. Work waiting: none

Command: `tabloio queue --person olive@example.org --ref main --level detail`
