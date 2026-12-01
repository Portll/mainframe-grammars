# mainframe-grammars

TextMate grammars for mainframe languages that have no openly licensed grammar elsewhere.

| Language | Scope | Extensions | Grammar |
| --- | --- | --- | --- |
| CICS CSD (DFHCSDUP resource definitions) | `source.cics-csd` | `.csd` | [`grammars/cics-csd.tmLanguage.json`](grammars/cics-csd.tmLanguage.json) |
| CLIST (TSO/E command lists) | `source.clist` | `.clist` | [`grammars/clist.tmLanguage.json`](grammars/clist.tmLanguage.json) |
| Easytrieve | `source.easytrieve` | `.ezt` | [`grammars/easytrieve.tmLanguage.json`](grammars/easytrieve.tmLanguage.json) |

The grammars work in any TextMate-compatible editor, and the repository is also a VS Code extension.
They are written from the public IBM and Broadcom language references.

## Tests

```sh
npm test
```

Each grammar has scope assertions under `test/<name>/`, run with
[`vscode-tmgrammar-test`](https://github.com/PanAeon/vscode-tmgrammar-test).

## Licence

MIT. See [LICENSE](LICENSE).
