# Internet-Draft source

`draft-behring-cvd-policy.md` is the single canonical source for
`draft-behring-cvd-policy-01`. The build converts it to RFCXML v3 and renders
text and HTML under `build/`. The generated files are committed for review,
but this Markdown file remains the only canonical source.

Revision -01 was published on 30 November 2026. See the
[published RFCXML](https://www.ietf.org/archive/id/draft-behring-cvd-policy-01.xml)
and the [Datatracker record](https://datatracker.ietf.org/doc/draft-behring-cvd-policy/).
The published XML is the fixed submission; subsequent local source edits do not
change it.

Authors:

- Ben Luca Behring — Skalvar Technologies — behring@skalvar.de — Germany
- Marco Berg — Skalvar Technologies — berg@skalvar.de — Germany

## Build

Requirements: Ruby, `gem`, `uv`/`uvx`, Python, GNU Make, Node.js, npm, and
`xmllint`. The Makefile pins the top-level Kramdown-RFC, ERB, and `xml2rfc`
versions, installs the gems into `draft/.gems/`, and runs `xml2rfc` through
`uvx`; neither tool is installed globally. Transitive dependencies and runtime
versions are not lockfile-pinned, so the build checks committed outputs rather
than claiming byte-for-byte reproducibility across environments. Use Ruby
3.3.8 and Python 3.12.14 to match the published -01 build.

```sh
cd draft
make                 # RFCXML v3, text, and HTML
make check           # draft, Spec corpus, and pinned Core-reference checks
make clean
```

Outputs:

```text
build/draft-behring-cvd-policy-01.xml
build/draft-behring-cvd-policy-01.txt
build/draft-behring-cvd-policy-01.html
```

`REQUIREMENTS-MAPPING.md` maps every V1 requirement ID to a stable Draft
anchor. Regenerate it only from the canonical source:

```sh
node scripts/check-draft.mjs --write-mapping
```

The checker validates all five embedded policy examples, including the RFC
8792-folded CSAF declaration example, and traces the revision's CSR-001 through
CSR-014 alongside the existing requirement IDs. The Core-reference check pins
Web commit `0d7ad38d7751207a8939cd02a854b775f9ccd38c` and explicitly passes the
current Spec checkout through `CVD_SPEC_DIR`, so the external corpus checks are
included.

Implementation Status records public TypeScript and native Rust revisions,
Rust crate version 0.1.1, npm Core version 0.6.0, and the limits of the comparison
evidence inspected on 30 November 2026. Source revisions, package releases, and
deployed behavior are separate evidence. See [READINESS.md](READINESS.md) for
the review record and remaining implementation differences.

No target in this directory publishes, uploads, submits, tags, or pushes the
Draft.
