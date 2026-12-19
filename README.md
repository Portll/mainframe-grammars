# mainframe-grammars

TextMate grammars for five mainframe languages: CICS CSD, TSO/E CLIST, Easytrieve, IDCAMS and DFSORT.

| Language | Scope | Extensions | Grammar |
| --- | --- | --- | --- |
| CICS CSD (DFHCSDUP resource definitions) | `source.cics-csd` | `.csd` | [`grammars/cics-csd.tmLanguage.json`](grammars/cics-csd.tmLanguage.json) |
| CLIST (TSO/E command lists) | `source.tso-clist` | `.clist` | [`grammars/tso-clist.tmLanguage.json`](grammars/tso-clist.tmLanguage.json) |
| Easytrieve | `source.easytrieve` | `.ezt` | [`grammars/easytrieve.tmLanguage.json`](grammars/easytrieve.tmLanguage.json) |
| IDCAMS (Access Method Services commands) | `source.idcams` | `.idcams` | [`grammars/idcams.tmLanguage.json`](grammars/idcams.tmLanguage.json) |
| DFSORT control statements | `source.dfsort` | `.dfsort` | [`grammars/dfsort.tmLanguage.json`](grammars/dfsort.tmLanguage.json) |

The grammars work in any TextMate-compatible editor, and the repository is also a VS Code extension.
They are written from the public IBM and Broadcom language references.

The CLIST grammar uses the scope `source.tso-clist` and language id `tso-clist` so it can be
installed alongside other CLIST extensions that claim `source.clist`. The `.csd` and `.ezt`
extensions are shared with Csound documents and EZT templates, so an editor may pick the wrong
language for a file; set the language manually in that case.

IDCAMS and DFSORT input usually lives in JCL instream data or PDS members with no extension. The
`.idcams` and `.dfsort` extensions are for files kept outside the mainframe; elsewhere, set the
language manually.

## Tests

```sh
npm test
```

Each grammar has scope assertions under `test/<name>/`, run with
[`vscode-tmgrammar-test`](https://github.com/PanAeon/vscode-tmgrammar-test).

## Licence

MIT. See [LICENSE](LICENSE).
