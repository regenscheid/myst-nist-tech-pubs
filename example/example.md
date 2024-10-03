---
title: MystMD NIST Tech Pubs Example
exports:
  - format: tex
    template: ../
authors:
  - name: Andrew Regenscheid
    orcid: 0000-0002-7859-8394
    affiliations:
      - National Institute of Standards and Technology\
short_title: Tech Pubs Ex.
subtitle: A Prototype
doi: 10.6028/NIST.XXX.XXXX
options:
  publication_identifier: NIST SP 800-123
keywords:
  - MyST Templates
  - NIST
numbering: true

---


+++ {"part": "abstract"}

This is your abstract!

+++

# Introduction

Other content!

# This is Second Section

This is the beginning of the next section.

(subsection_target)=
## A Subsection

Here's an example of a subsection.

This section includes an example of a figure!  While images can be embedded using the basic markdown syntax, MyST has a figure directive that supports numbering, labels, and captions. That directive is used in [](#fig_proofing_process).

```{figure} images/ProofingProcess.pdf
:label: fig_proofing_process
:alt: Alternate text for the proofing process
:align: center

Proofing Process
```

Cross references to figures and other targets can be done in different ways.  The previous paragraph used Markdown-style syntax.  You can also reference @fig_proofing_process using shorthand.

## A Second Subsection

The figure directive shown in [](#subsection_target) isn't the only special feature.  You can do cross-references to other sections.  That's how the previous section was referred to. 

```{include} appendix.md

```