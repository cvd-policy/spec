# Draft -01 Publication and Submission Readiness

Pre-submission review and publication on 30 November 2026.

## Publication state

The individual Internet-Draft `draft-behring-cvd-policy-01` was published on
30 November 2026. The [Datatracker record](https://datatracker.ietf.org/doc/draft-behring-cvd-policy/)
shows -01 and its publication date; the
[published RFCXML](https://www.ietf.org/archive/id/draft-behring-cvd-policy-01.xml)
matches the submitted XML byte for byte (131315 bytes, SHA-256
`edd00f2b5a4f5031d89da9269f0544c1ef9c91fb20a144c92b5ee67c19a3a1b9`).
The record below preserves the pre-submission checks; publication does not
retroactively complete an interrupted check.

## Pre-submission checks

At preflight, local source, rendered examples, XML, and reference checks passed.
idnits3 3.3.0 in submission mode returned `pass`, with zero errors and one version
warning. That warning says the document does not exist, contrary to the
then-public Datatracker entry showing -00. A separate request to the REST
lookup endpoint returned HTTP 403; idnits3 interprets unsuccessful lookups as
missing documents. Its original request status was not logged, so that cause
is an explanation consistent with the observations, not a recorded HTTP status
from the checker run. A submission-mode version warning is not a reason to
rename the published -01 to -00 or -02.

The classic idnits 2.17.1 submission check did not finish: its preliminary
metadata downloads stalled, and the process was stopped after 180 seconds
before it checked the document. No legacy error/warning totals or successful
legacy gate are claimed. Publication does not change that result.

## Document changes since the 11 November review

- Updated the document date and Implementation Status to 30 November.
- Recorded public npm Core 0.6.0 and the current Web source and CI run.
- Expanded CSAF in the abstract.
- Wrapped two JSON property/value pairs at whitespace boundaries, preserving
  their JSON values and removing the previous 78-column lines.
- Moved Changes from -00 into the actual appendix.
- Updated the existing checker date and reference pins.

The normative requirements and all policy example values are unchanged.
There is no Aeskal mention in the draft. The Rust implementation remains
described as a separate native code implementation from the same project.

## Public evidence

| Component | Verified revision or release |
| --- | --- |
| Spec | `955f01c67391c832c970661329c7da5fdbf011af` |
| Web | `0d7ad38d7751207a8939cd02a854b775f9ccd38c` |
| Web CI | [Run 43051289424](https://github.com/cvd-policy/web/actions/runs/43051289424), success on that exact revision |
| npm Core and CLI | Version 0.6.0, release source `156a445cb655fa47c3f4de0f8bac97b50cfe9601` |
| Rust | `885cd3330f087292b216ae50c8df0caff0d82d50` |
| Rust CI | [Run 42805600198](https://github.com/cvd-policy/cvd-policy-rs/actions/runs/42805600198), success on that exact revision |
| Rust crate | `cvd-policy` 0.1.1 (module `cvd_policy`), source `7f52cdd94cb914ba894427a7e2999f97f2f75192` |

At preflight, the complete Web Core source tree matched the November 11 review
baseline, and Spec and Rust main were unchanged. The prepared Draft changes had
not been pushed to the Spec repository; public main still contained the earlier
Implementation Status. The standalone XML was the intended upload.

## Checks recorded at preflight

- Existing source and rendered Draft checker: 85 requirements, five policy
  examples, and two cited evaluation vectors.
- Clean build with Kramdown-RFC 1.7.43, ERB 6.0.7, and xml2rfc 3.34.0.
- XML well-formedness and standalone-source check, all cross-references
  resolved, unique anchors, matching date and document name.
- Semantic comparison of normative text and JSON example values against the
  previously reviewed draft.
- No TXT lines longer than 72 columns, no renderer warnings.
- Updated pinned Core-reference check: 268 tests in 11 files passed, no skips,
  with explicit `CVD_SPEC_DIR`.
- idnits3 submission check as qualified above.
- Classic idnits attempt as qualified above.

No complete `make check` invocation was claimed for preflight. Its final
Git-index comparison did not describe uncommitted replacement build artifacts.

## Repository verification after publication

With the submitted artifacts staged, `npm run check:draft` passed, including
the final Git-index comparison. A clean build with the existing renderer pins,
Ruby 3.3.8 and Python 3.12.14 reproduced all three submitted files byte for
byte. A build with Ruby 3.4.12 and Python 3.14.10 differed only in the runtime
version recorded in the XML and HTML generator comments.

The IETF archive TXT also matches the repository TXT byte for byte. The
archive HTML uses xml2rfc 3.35.0; its presentation metadata, whitespace and CSS
differ, but its document body matches the repository rendering after excluding
the script injected by the archive's delivery layer.

## Known implementation limits

The 220-case recorded Rust/TypeScript comparison includes twelve classified
differences, including a precision-dependent case with different Testing
Permission statuses (`numeric-permission-exact-decimal-condition`):
TypeScript reports `publisher-stated-permitted`; Rust reports
`conditions-not-satisfied`. This remains a separate follow-up. The TypeScript
case was reproduced in the November 11 review; no full differential replay
was repeated for this submission check. Core source was unchanged at preflight,
and full interchangeability is not claimed. The report records agreement for
42 shared CSAF declaration cases and 17 additional declaration URI cases. Two
code implementations do not establish independent organizational development.

Policy declaration assessment does not validate complete CSAF report
documents, establish live intake behavior, or prove product integration. The
declaration refers specifically to CSAF 2.1 CSD04.
These limits remain explicit in Implementation Status.
