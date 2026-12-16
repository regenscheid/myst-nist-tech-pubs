---
title: Example SP 800-Series Publication
short_title: Example Publication
doi: 10.6028/NIST.XXX.XXXX
authors:
  - name: Author Name
    affiliation: NIST
options:
  publication_identifier: NIST SP 800-999
  publication_number: 800-999
  publication_month: January
  publication_year: "2026"
  draft: true
  draft_stage: Initial Public Draft
numbering:
  title: false
  headings: true
  "proof:requirement":
    within: heading_1
---

+++ {"part": "abstract"}

A short abstract. The abstract part is required by the template.

+++

## First Section

Body text.

:::{requirement}
:label: req-example
Implementations **shall** do the thing this publication requires.
:::

A reference to [](#req-example) resolves to its number.

:::{note}
An admonition, rendered as a framed box.
:::

### A Subsection

More text.

## Acronyms {.appendix}

Appendix lettering comes from the `{.appendix}` class, handled by
`plugins/appendixNumberingPlugin.mjs`.
