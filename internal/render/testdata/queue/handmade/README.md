# Hand-made fixtures

The fixtures below are not drawn from a corpus entry. No entry of the corpus
at language 0.5.0 holds a definition gate that states its fields, with an
authorisation owed and a review owed, so `design/5b01/defined.sh` builds the
project, and tablo draws the fixtures from it. A regeneration of this view's
fixtures from the corpus leaves them as they stand.

| File | Holds | Why it stays hand-made |
|---|---|---|
| `../defined-olive.json` | Olive's queue: a review owed, authorisations owed at `undefined` and at `defined`, and a reaffirmation | The project comes from `design/5b01/defined.sh`, built on the entry `gate-conditions` |
| `../defined-pat.json` | Pat's queue: work ready at `defined` and `design`, a reaffirmation and three items waiting | The same project |

`TestRealMockups` in `internal/cli/mockups_test.go` names them in `handMade`
and runs no command line for them. Change them only with the cases they
serve.
