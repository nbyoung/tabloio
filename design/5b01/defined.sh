#!/bin/sh
# defined.sh: builds the project of the fixtures queue/defined-olive and
# queue/defined-pat and of the brief defined-a9b0-defined. No corpus entry
# holds a queue whose definition gate states its fields, so the project
# starts from the built corpus entry gate-conditions.
#
#   sh defined.sh <corpus build>/gate-conditions <new directory>
#
# On the entry's one commit it adds three. Olive gives the defined gate the
# fields of the software gate set of language 0.5.0, adds the reason
# review, and plans f7a8, whose design olive reviews, and a9b0, which pat
# defines. Pat proposes c3d4, with no status, and d5e6 at defined. Pat
# hands f7a8 off at design. draw.sh draws the fixtures from the project.
set -eu
src=$1 dir=$2
test ! -e "$dir"
cp -a "$src" "$dir"
cd "$dir"
export GIT_AUTHOR_DATE='2026-09-02T12:00:00+00:00' GIT_COMMITTER_DATE='2026-09-02T12:00:00+00:00'
as() { GIT_AUTHOR_NAME=$1 GIT_AUTHOR_EMAIL=$2 GIT_COMMITTER_NAME=$1 GIT_COMMITTER_EMAIL=$2 git commit -q -m "$3"; }

python3 - .tableaux/gates.yaml <<'PY'
import sys
p = sys.argv[1]
s = open(p).read()
old = '  - { key: defined,   symbol: 📝, name: Defined,   criteria: "Title, description, assignee and references define the outcome" }\n'
new = '''  - key: defined
    symbol: 📝
    name: Defined
    criteria: Title, description, assignee and references define the outcome
    risk: Nobody agrees what the task delivers, why, or who answers for it
    conditions:
      - The title is a noun phrase that names the main artefact the task delivers or the property it achieves
      - The title is short enough to recognise at a glance and specific enough to tell the task apart from every other task in the project
      - The description states the outcome, its purpose and its scope, including what lies outside it, well enough that an informed domain expert can specify the mockup and the functional prototype
      - The assignee answers for all the task's work, doing it or delegating it through the task's junctions
      - The references cite every applicable historical precedent, requirement, design pattern and technical constraint
      - The junctions, the task's own or those it inherits, record each gate that does not apply and each gate the task hands to a subproject
      - The requirements name every task whose result this task needs
    guidance:
      - The description states the outcome, not the method; detail that belongs to the design binds the solution too early
      - A change to an authorised task by anyone but one of its authorities returns it to proposed (the Tableaux README.md, Proposed and authorised tasks), so a definition that has to change often was not ready
      - A task with no applicable reference carries none; the condition asks for every reference that applies, not for at least one
'''
assert old in s
s = s.replace(old, new)
old = '  - { key: blocked, symbol: ⛔, synopsis: An external resource is unavailable }\n'
assert old in s
s = s.replace(old, old + '  - { key: review,  symbol: 👓, synopsis: The work waits for its reviewer }\n')
open(p, 'w').write(s)
PY
cat > .tableaux/tasks/f7a8.yaml <<'T'
title: Reviewed leaf
description: A leaf whose design olive reviews.
assignee: pat@example.org
references:
  - { url: README.md }
junctions:
  design: { reviewer: olive@example.org }
parent: { id: "e4a1", order: 2 }
T
cat > .tableaux/tasks/a9b0.yaml <<'T'
title: Planned leaf
description: A leaf olive plans for pat to define.
assignee: pat@example.org
references:
  - { url: README.md }
parent: { id: "e4a1", order: 5 }
T
git add .tableaux
as 'Olive Marsh' olive@example.org 'State the defined gate in full and plan two leaves'

cat > .tableaux/tasks/c3d4.yaml <<'T'
title: Proposed leaf
description: A leaf pat proposes.
assignee: pat@example.org
references:
  - { url: README.md }
parent: { id: "e4a1", order: 3 }
T
cat > .tableaux/tasks/d5e6.yaml <<'T'
title: Defined proposal
description: A leaf pat proposes and records at defined.
assignee: pat@example.org
references:
  - { url: README.md }
parent: { id: "e4a1", order: 4 }
T
printf 'gate: defined\nstate: nominal\n' > .tableaux/status/d5e6.yaml
git add .tableaux
as 'Pat Lee' pat@example.org 'Propose two leaves'

printf 'gate: defined\nstate: nominal\nreason: review\nnote: The design waits on the branch\n' > .tableaux/status/f7a8.yaml
git add .tableaux
as 'Pat Lee' pat@example.org 'Hand the reviewed leaf off at design'
