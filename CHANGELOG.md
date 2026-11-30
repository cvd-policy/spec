# Changelog

## Unreleased — Version 1 pre-standard candidate

- Records the publication of individual Internet-Draft
  [revision -01](https://www.ietf.org/archive/id/draft-behring-cvd-policy-01.xml)
  on 30 November 2026 ([Datatracker](https://datatracker.ietf.org/doc/draft-behring-cvd-policy/)).
  The revision adds an optional declaration of CSAF 2.1 CSD04 Profile 9
  reporting channels. It records local declaration implementation checks,
  but does not claim CSAF report processing or independent interoperability.
- Keeps the JSON format version at 1 and leaves published 0.x formats, legacy
  examples, package versions, and the report-0.1 profile unchanged.
- Adds an isolated V1 specification, schema, examples, corpus, security.txt and
  evaluation vectors, plus a complete normative requirement-to-test map.
- Adds the individual Draft -01 authoring source, version-pinned
  RFCXML/text/HTML build, requirement traceability map, and review-readiness
  report. Existing V1 core semantics remain unchanged; -01 adds the separate
  optional CSAF declaration contract.
- Leaves published 0.1 and 0.2 artifacts unchanged. Adding Draft -01 creates no
  repository release or tag and does not migrate existing documents.

## Errata

Corrections to the prose of a released version. A published version never
changes; where the text and the schema disagreed, the schema governed all along,
so nothing anyone published needs reissuing.

- **0.2, section 4.2** — the field table gave the type of `cvd_policy` as
  `"0.1"`, which had been true of the 0.1 text it was copied from. The 0.2
  schema pins `"0.2"` and section 5.3 sets out how the versions coexist; only
  the table was wrong. It now reads `"0.1"` or `"0.2"`, in both languages.
- **0.2, section 6** — the text still said "version 0.1 defines no signature
  mechanism", written before 0.2 existed and equally true of it. It now says
  that no published version defines one. The section also notes what a
  publisher meets in practice: a `security.txt` may be clear-signed, and adding
  `CVD-Policy` to such a file breaks that signature.
- **German translation, wording only** — "Werkzeug" now reads "Tool", which is
  what German-speaking developers call one. The English text governs and did not
  change; neither did any requirement.
- **0.2, section 9** — the IANA list named the `security.txt` field and the media
  type but not the well-known URI, although section 3.2 mints one and RFC 8615
  says an application that mints a well-known URI MUST register it. The
  obligation was open and unrecorded. Section 9 now names it first, and states
  that the registry asks for Specification Required rather than a Standards Track
  RFC — a bar this document already meets — so the registration need not wait for
  adoption. Nothing about where a publisher puts the file changed: section 3.2
  still reads `/.well-known/cvd.json`, and no published document needs reissuing.

## 0.2 — released

Adds one optional field. Every 0.1 document stays valid, and consumers of 0.2
must keep reading 0.1 documents.

- `report_requirements.intake` — where a structured report may be submitted, in
  which shape, and whether anonymous submission is accepted. `https` only, no
  credentials, and the endpoint may be delegated to a provider.
- Normative rules for consumers: never submit without a person confirming it,
  show the receiving host, never attach files automatically, fall back to a
  contact channel when submission fails.
- New profile `report-0.1`: the shape of an incoming report. Three required
  fields, exploitation as a three-state value, consent split into three separate
  decisions.
- Section 5.3 states how versions coexist.

## 0.1 — released

First draft.

- `security.txt` field `CVD-Policy`, well-known path `/.well-known/cvd.json`
- Required fields: `cvd_policy`, `canonical`, `expires`, `organization`,
  `contact`, `research`, `scope`, `report_requirements`
- Four postures: `open`, `limited`, `report_only`, `prohibited`
- Scope precedence: `out_overrides_in`, `explicit_order`
- Testing rules with normative `conditions`
- Optional `testing`, `disclosure`, `profiles`
- Consumers ignore unknown fields and treat unknown activities as prohibited
